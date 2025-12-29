clc;
clear;

num = [1 3];
den = [1 5 9 5];
sys = tf(num,den)
rlocus(sys)
