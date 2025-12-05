% --- START OF SAFE CODE ---

% 1. Load the data
data = readtable('classData.csv');

% 2. Create the Fault Code (0 to 15)
% This converts the 4 binary columns into a single number
codes = (data.G .* 8) + (data.C .* 4) + (data.B .* 2) + (data.A .* 1);

% 3. Define the Names List
% We list the names in order from 0 to 15
faultNames = ["Normal", "Phase A", "Phase B", "Phase AB", ...
              "Phase C", "Phase AC", "Phase BC", "Phase ABC", ...
              "Ground", "Phase A-G", "Phase B-G", "Phase AB-G", ...
              "Phase C-G", "Phase AC-G", "Phase BC-G", "Phase ABC-G"];

% 4. Assign the Names
% We use the 'code' to pick the correct name from the list above.
% (We add +1 because MATLAB counts starting from 1, not 0)
data.Fault_Type = categorical(faultNames(codes + 1)'); 

% 5. Clean up old columns
data.G = []; 
data.C = []; 
data.B = []; 
data.A = [];

% 6. Launch the App
classificationLearner(data, 'Fault_Type');

% --- END OF SAFE CODE ---