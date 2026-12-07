altitudeParameters;

% --- 2. ساخت خودکار مدل سیمولینک ---
modelName = 'Drone_Altitude_1DOF';
if bdIsLoaded(modelName)
    close_system(modelName, 0);
end
new_system(modelName);
open_system(modelName);

% افزودن بلوک‌ها
add_block('simulink/Sources/Step', [modelName '/Target_Altitude'], 'Position', [30, 100, 70, 130], 'Time', '1', 'After', '5');
add_block('simulink/Math Operations/Sum', [modelName '/Error_Sum'], 'Position', [120, 105, 140, 125], 'Inputs', '+-');
add_block('simulink/Continuous/PID Controller', [modelName '/PID'], 'Position', [180, 95, 230, 135], 'P', 'Kp', 'I', 'Ki', 'D', 'Kd');
add_block('simulink/Discontinuities/Saturation', [modelName '/Thrust_Limit'], 'Position', [270, 100, 310, 130], 'UpperLimit', 'T_max', 'LowerLimit', 'T_min');
add_block('simulink/Continuous/Transfer Fcn', [modelName '/Motor_Dynamics'], 'Position', [350, 95, 420, 135], 'Numerator', '[1]', 'Denominator', '[tau_motor 1]');
add_block('simulink/Sources/Constant', [modelName '/Gravity_Weight'], 'Position', [400, 180, 440, 200], 'Value', 'm*g');
add_block('simulink/Math Operations/Sum', [modelName '/Net_Force'], 'Position', [460, 105, 480, 125], 'Inputs', '+-');
add_block('simulink/Math Operations/Gain', [modelName '/Acc_Gain'], 'Position', [520, 100, 560, 130], 'Gain', '1/m');
add_block('simulink/Continuous/Integrator', [modelName '/Velocity_Integrator'], 'Position', [600, 100, 630, 130]);
add_block('simulink/Continuous/Integrator', [modelName '/Position_Integrator'], 'Position', [670, 100, 700, 130]);
add_block('simulink/Signal Routing/Mux', [modelName '/Mux'], 'Position', [750, 70, 755, 140], 'Inputs', '2');
add_block('simulink/Sinks/Scope', [modelName '/Scope'], 'Position', [790, 90, 830, 120]);

% سیم‌کشی بلوک‌ها
add_line(modelName, 'Target_Altitude/1', 'Error_Sum/1');
add_line(modelName, 'Error_Sum/1', 'PID/1');
add_line(modelName, 'PID/1', 'Thrust_Limit/1');
add_line(modelName, 'Thrust_Limit/1', 'Motor_Dynamics/1');
add_line(modelName, 'Motor_Dynamics/1', 'Net_Force/1');
add_line(modelName, 'Gravity_Weight/1', 'Net_Force/2');
add_line(modelName, 'Net_Force/1', 'Acc_Gain/1');
add_line(modelName, 'Acc_Gain/1', 'Velocity_Integrator/1');
add_line(modelName, 'Velocity_Integrator/1', 'Position_Integrator/1');

% فیدبک و مانیتورینگ
add_line(modelName, 'Position_Integrator/1', 'Error_Sum/2', 'autorouting', 'on');
add_line(modelName, 'Target_Altitude/1', 'Mux/1', 'autorouting', 'on');
add_line(modelName, 'Position_Integrator/1', 'Mux/2', 'autorouting', 'on');
add_line(modelName, 'Mux/1', 'Scope/1');

set_param(modelName, 'StopTime', '10');
disp('مدل با موفقیت ساخته و باز شد!');
