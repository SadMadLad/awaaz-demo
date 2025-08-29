class AwaazController < ApplicationController
  AUDIO_FILES = {
    guitar: "guitar",
    saxophone: "saxophone",
    white_noise: "white-noise"
  }.with_indifferent_access

  before_action :set_audio_file, except: :index

  def index
  end

  def rms
    @rms = Awaaz.rms(@samples)
    @timeframe = Awaaz.frames_to_time(@rms, sample_rate: @sample_rate)
  end

  def zcr
    @zcr = Awaaz.zcr(@samples)
    @timeframe = Awaaz.frames_to_time(@zcr, sample_rate: @sample_rate)
  end

  def spectral_centroid
    @spectral_centroids = Awaaz.spectral_centroids(@samples, sample_rate: @sample_rate)
    @timeframe = Awaaz.frames_to_time(@spectral_centroids, sample_rate: @sample_rate)
  end

  def spectral_bandwidth
    @spectral_bandwidths = Awaaz.spectral_bandwidth(@samples, sample_rate: @sample_rate)
    @timeframe = Awaaz.frames_to_time(@spectral_bandwidths, sample_rate: @sample_rate)
  end

  def spectral_rolloff
    @spectral_rolloffs = Awaaz.spectral_rolloff(@samples, sample_rate: @sample_rate)
    @timeframe = Awaaz.frames_to_time(@spectral_rolloffs, sample_rate: @sample_rate)
  end

  def spectral_flatness
    @spectral_flatness = Awaaz.spectral_flatness(@samples)
    @timeframe = Awaaz.frames_to_time(@spectral_flatness, sample_rate: @sample_rate)
  end

  private

  def set_audio_file
    @key = params[:audio].presence || :guitar
    audio_file = AUDIO_FILES[@key]
    audio_file_path = Rails.root.join("app", "assets", "audio", "#{audio_file}.mp3")
    params[:audio] = audio_file

    @title = audio_file.titleize
    @samples, @sample_rate = Awaaz.load(audio_file_path.to_s)
  end
end
