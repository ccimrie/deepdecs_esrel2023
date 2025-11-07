import tensorflow as tf
import tensorflow_io as tfio
import tensorflow_hub as hub
import numpy as np

# FILENAME = 'gs://bioacoustics-www1/sounds/Cross_02_060203_071428.d20_7.wav'
FILENAME='gs://noaa-passive-bioacoustic/pifsc/audio/pipan/wake/pipan_wake_01/audio/Wake_S_01_100129_235200.df20.x.flac'
# audio = tfio.audio.AudioIOTensor('gs://cloud-samples-tests/speech/brooklyn.flac')
audio = tfio.audio.AudioIOTensor(FILENAME)
model = hub.load('https://tfhub.dev/google/humpback_whale/1')

# waveform, sample_rate = tf.audio.decode_wav(tf.io.read_file(FILENAME))
# print(sample_rate)
# print(np.shape(waveform))
# waveform, sample_rate = tfio.audio.decode_flac(tf.io.read_file(FILENAME))
# sample_rate=16000
# # print(np.shape(audio))

# # scores, embeddings, spectogram = model(tf.expand_dims(audio[0:75000],0))

# # waveform = tf.expand_dims(waveform, 0)  # makes a batch of size 1
# # print(np.shape(waveform))
# context_step_samples = tf.cast(rate, tf.int64)
# score_fn = model.signatures['score']
# scores = score_fn(waveform=audio, context_step_samples=context_step_samples)
# print(scores)

# import tensorflow.compat.v1 as tf
# import tensorflow_hub as hub

# # FILENAME = 'gs://bioacoustics-www1/sounds/Cross_02_060203_071428.d20_7.wav'
# FILENAME='gs://noaa-passive-bioacoustic/pifsc/Wake/Wake06/audio/Wake_S_06_160417_020115.df20.x.flac'


# model = hub.load('https://tfhub.dev/google/humpback_whale/1')

# waveform, _ = tf.audio.decode_wav(tf.io.read_file(FILENAME))
# waveform = tf.expand_dims(waveform, 0)  # makes a batch of size 1

# pcen_spectrogram = model.front_end(waveform)
# context_window = pcen_spectrogram[:, :128, :]
# features = model.features(context_window)
# logits = model.logits(context_window)
# probabilities = tf.nn.sigmoid(logits)

# print({
#     'pcen_spectrogram': pcen_spectrogram,
#     'features': features,
#     'logits': logits,
#     'probabilities': probabilities,
# })