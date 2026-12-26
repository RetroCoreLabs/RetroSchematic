"""One network, one file.

torch.onnx.export puts the weights of a network in a second file (<out>.data) beside the
network when it uses its newer exporter. The program's networks are single files: git LFS
takes models/*.onnx only, and the program's "put a round in use" step
(RetroSchematic.Model/ReviewTraining.cs, UseModel) copies the one .onnx file. Seen on
2026-12-26: round R001's det-R001.onnx was 112 kB with a 4.8 MB det-R001.onnx.data beside it,
so copying the .onnx alone would have left a network with no weights.

Every script that writes a network for the program calls one_file() right after the export.
"""
import os


def one_file(path):
    """Read the weights of <path>.data back in and save the network again with them inside.

    Does nothing when there is no <path>.data. Returns the size of the file in bytes."""
    data = path + ".data"
    if os.path.isfile(data):
        import onnx
        onnx.save(onnx.load(path), path)   # load() reads the weights file found beside the network
        os.remove(data)
    return os.path.getsize(path)
