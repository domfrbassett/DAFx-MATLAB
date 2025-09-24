% % Powers of two
% 
% for i = 1:10
%     x = 2^i;
%     disp(x);
% end
% 
% disp("----------------------------------")
% 
% % Adding numbers
% 
% num1 = input('Enter a numerical input: ');
% num2 = input('Enter a second numerical input: ');
% 
% numresult = num1 + num2;
% disp(['The value is: ', num2str(numresult)])
% 
% % RMS
% 
% my_array = [0.01, 0.02, 0.03, 0.035, 0.36, 0.37];
% 
% rmsval = rms(my_array);
% 
% disp(['The RMS amplitude of your array is: ', num2str(rmsval)])
% 
% rmsvalCust = rms_calc(my_array);
% disp(['The RMS amplitude of your array is: ', num2str(rmsval)])

[sig, fs] = audioread("quack.wav");
sig = (sig);
dims = size(sig);
n_samples = dims(1);
n_channels = dims(2);

dur = n_samples / fs;
ts = 1/fs;

t = (0:(n_samples - 1)) * ts;
figure(1);
plot(t, sig);
ylim([-1, 1]);
time_label = "Time (s)";
xlabel(time_label);

% amplitude normalisation

% norm_factor = 1;
% normsig = norm_factor * (sig / max(abs(sig)));
% 
% % rms normalisation
% 
% rmssig = rms_calc(sig);
% targetrms = 0.5;
% rmsnormsig = targetrms * (sig / rmssig);
% 
% rmsofrmsnormsig = rms_calc(rmsnormsig);
% disp(rmsofrmsnormsig)

% N = length(sig);
% % fadeIn = linspace(0, 1, 0.2*N);
% logfadeIn = logspace(-3, 0, 0.45*N);
% lin = ones(1, 0.1*N);
% % fadeOut = linspace(1, 0, 0.2*N);
% logfadeOut = logspace(0, -3, 0.45*N);
% % fadeIn = fadeIn';
% logfadeIn = logfadeIn';
% lin = lin';
% % fadeOut = fadeOut';
% logfadeOut = logfadeOut';
% win = [logfadeIn; lin; logfadeOut];
% 
% fadedSignal = sig .* win;
% 
% plot(fadedSignal);
% hold on
% plot(win, 'r')

% reversedaudio = flipud(sig);
% sound(reversedaudio, fs)

% swapped_chans = sig(:, [2, 1]);

%plot(swapped_chans)

chanL = sig(:, 1);
chanR = sig(:, 2);
monoSum = (chanL + chanR) / 2;

%plot(monoSum)

lengthSig = size(sig,1) / fs;
disp(lengthSig)

startTime = round(0.5 * fs);
endTime   = round(0.8 * fs);

cutPortion = sig(startTime:endTime, :);

time_label = "Time (s)";

t2 = (startTime:endTime) / fs;   % time axis in seconds

figure(3);
plot(t2, cutPortion);
xlabel(time_label);

function rmsVal = rms_calc(array)
    sqarray = array .^ 2;
    meanVal = mean(sqarray);
    rmsVal = sqrt(meanVal);
end