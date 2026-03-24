clc;
clear;
close all;

recObj = audiorecorder(44100, 16, 1);
disp('Start speaking...')
recordblocking(recObj, 5);
disp('Recording finished')

x = getaudiodata(recObj);
fs = 44100;

sound(x, fs);
pause(length(x)/fs + 1);

stretchFactor = input('Enter time stretch factor (e.g., 1.5 slow, 0.7 fast): ');
[p1, q1] = rat(1/stretchFactor);
y_stretch = resample(x, p1, q1);

sound(y_stretch, fs);
pause(length(y_stretch)/fs + 1);

pitchFactor = input('Enter pitch factor (e.g., 1.2 up, 0.8 down): ');
[p2, q2] = rat(pitchFactor);
y_pitch = resample(x, p2, q2);

targetLen = length(x);
if length(y_pitch) > targetLen
    y_pitch = y_pitch(1:targetLen);
else
    y_pitch = [y_pitch; zeros(targetLen - length(y_pitch),1)];
end

sound(y_pitch, fs);

figure;
subplot(3,1,1);
spectrogram(x,256,200,256,fs,'yaxis');
title('Original Signal');

subplot(3,1,2);
spectrogram(y_stretch,256,200,256,fs,'yaxis');
title('Time-Stretched Signal');

subplot(3,1,3);
spectrogram(y_pitch,256,200,256,fs,'yaxis');
title('Pitch-Shifted Signal');

disp('Processing Completed');