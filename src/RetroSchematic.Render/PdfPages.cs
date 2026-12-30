//
// SPDX-License-Identifier: MIT
// Copyright (c) 1985-2026 Ronny Hansen
// RetroCore Labs — https://github.com/RetroCoreLabs
//

using System;
using System.IO;
using PDFtoImage;
using PDFtoImage.Exceptions;
using SkiaSharp;

namespace RetroSchematic.Render
{
    /// <summary>
    /// PDF pages as pictures, for source pages: the Original view shows a PDF page, and packing
    /// a .rsx stores a PDF source as the PNG of its one page at 300 dpi. Uses PDFium through the
    /// PDFtoImage package (MIT).
    /// </summary>
    public static class PdfPages
    {
        /// <summary>
        /// Renders one page of a PDF as PNG.
        /// </summary>
        /// <param name="pdf">
        /// The PDF file's bytes.
        /// </param>
        /// <param name="page">
        /// The page, 1 = first.
        /// </param>
        /// <param name="dpi">
        /// Dots per inch.
        /// </param>
        /// <returns>
        /// The PNG bytes.
        /// </returns>
        /// <exception cref="IOException">
        /// The page does not exist or the PDF cannot be read.
        /// </exception>
        public static byte[] Render(byte[] pdf, int page, int dpi)
        {
            int count = Count(pdf);
            if (page < 1 || page > count)
                throw new IOException("The PDF has " + count + " pages; page " + page + " does not exist.");
            using MemoryStream png = new();
            try
            {
#pragma warning disable CA1416 // PDFium runs on Windows, Linux and macOS, the platforms this program is built for
                Conversion.SavePng(png, pdf, page - 1, options: new RenderOptions(Dpi: dpi));
#pragma warning restore CA1416
            }
            catch (PdfException e)
            {
                throw new IOException("The PDF page " + page + " cannot be drawn: " + e.Message, e);
            }
            return png.ToArray();
        }

        /// <summary>
        /// Draws one page of a PDF as a PNG for keeping with a card: a page with no colour in it
        /// (a scanned drawing) is stored with one grey value per point, which makes the file a
        /// half to a third of the size; a page with colour is stored as <see cref="Render"/> gives it.
        /// </summary>
        /// <param name="pdf">
        /// The PDF's bytes.
        /// </param>
        /// <param name="page">
        /// The page, 1 = first.
        /// </param>
        /// <param name="dpi">
        /// The resolution.
        /// </param>
        /// <returns>
        /// The PNG's bytes.
        /// </returns>
        /// <exception cref="IOException">
        /// The bytes are not a PDF that PDFium can open, or the page does not exist.
        /// </exception>
        public static byte[] RenderForKeeping(byte[] pdf, int page, int dpi)
        {
            byte[] png = Render(pdf, page, dpi);
            using SKBitmap drawn = SKBitmap.Decode(png);
            if (drawn == null || drawn.BytesPerPixel != 4)
                return png;
            ReadOnlySpan<byte> px = drawn.GetPixelSpan();
            int count = drawn.Width * drawn.Height;
            // the four bytes of a point are colour, colour, colour, cover in either byte order
            for (int i = 0; i < count; i++)
            {
                int at = i * 4;
                if (px[at] != px[at + 1] || px[at] != px[at + 2] || px[at + 3] != 255)
                    return png;
            }
            using SKBitmap grey = new(new SKImageInfo(drawn.Width, drawn.Height, SKColorType.Gray8, SKAlphaType.Opaque));
            Span<byte> g = grey.GetPixelSpan();
            int stride = grey.RowBytes;
            for (int y = 0; y < drawn.Height; y++)
            {
                int row = y * drawn.Width * 4;
                int to = y * stride;
                for (int x = 0; x < drawn.Width; x++)
                    g[to + x] = px[row + (x * 4)];
            }
            using SKData data = grey.Encode(SKEncodedImageFormat.Png, 100);
            return data.ToArray();
        }

        /// <summary>
        /// The number of pages in a PDF.
        /// </summary>
        /// <param name="pdf">
        /// The PDF file's bytes.
        /// </param>
        /// <returns>
        /// The page count.
        /// </returns>
        /// <exception cref="IOException">
        /// The bytes are not a PDF that PDFium can open.
        /// </exception>
        public static int Count(byte[] pdf)
        {
            try
            {
#pragma warning disable CA1416
                return Conversion.GetPageCount(pdf);
#pragma warning restore CA1416
            }
            catch (PdfException e)
            {
                // the PDFium wrapper's own error, given as the IOException callers already handle
                throw new IOException("The file is not a PDF that can be read: " + e.Message, e);
            }
        }
    }
}
