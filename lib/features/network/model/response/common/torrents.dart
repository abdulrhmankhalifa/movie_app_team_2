import 'package:movies_app/core/constants/model_constants.dart';

class Torrents {
  String? url;
  String? hash;
  String? quality;
  String? type;
  String? isRepack;
  String? videoCodec;
  String? bitDepth;
  String? audioChannels;
  int? seeds;
  int? peers;
  String? size;
  int? sizeBytes;
  String? dateUploaded;
  int? dateUploadedUnix;

  Torrents({
    this.url,
    this.hash,
    this.quality,
    this.type,
    this.isRepack,
    this.videoCodec,
    this.bitDepth,
    this.audioChannels,
    this.seeds,
    this.peers,
    this.size,
    this.sizeBytes,
    this.dateUploaded,
    this.dateUploadedUnix,
  });

  Torrents.fromJson(Map<String, dynamic> json) {
    url = json[ModelConstants.url];
    hash = json[ModelConstants.hash];
    quality = json[ModelConstants.quality];
    type = json[ModelConstants.type];
    isRepack = json[ModelConstants.isRepack];
    videoCodec = json[ModelConstants.videoCodec];
    bitDepth = json[ModelConstants.bitDepth];
    audioChannels = json[ModelConstants.audioChannels];
    seeds = json[ModelConstants.seeds];
    peers = json[ModelConstants.peers];
    size = json[ModelConstants.size];
    sizeBytes = json[ModelConstants.sizeBytes];
    dateUploaded = json[ModelConstants.dateUploaded];
    dateUploadedUnix = json[ModelConstants.dateUploadedUnix];
  }

  Map<String, dynamic> toJson() {
    // ignore: unnecessary_new
    final Map<String, dynamic> data = <String, dynamic>{};
    data[ModelConstants.url] = url;
    data[ModelConstants.hash] = hash;
    data[ModelConstants.quality] = quality;
    data[ModelConstants.type] = type;
    data[ModelConstants.isRepack] = isRepack;
    data[ModelConstants.videoCodec] = videoCodec;
    data[ModelConstants.bitDepth] = bitDepth;
    data[ModelConstants.audioChannels] = audioChannels;
    data[ModelConstants.seeds] = seeds;
    data[ModelConstants.peers] = peers;
    data[ModelConstants.size] = size;
    data[ModelConstants.sizeBytes] = sizeBytes;
    data[ModelConstants.dateUploaded] = dateUploaded;
    data[ModelConstants.dateUploadedUnix] = dateUploadedUnix;
    return data;
  }
}
