import 'package:flutter/material.dart';

///clear all of image in memory
void clearMemoryImageCache() {
  PaintingBinding.instance?.imageCache?.clear();
}

/// get ImageCache
ImageCache getMemoryImageCache() {
  return PaintingBinding.instance?.imageCache;
}
