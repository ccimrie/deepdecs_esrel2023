dtmc

// Only consider grid cells?
// Use as building block for whole journey?

const double whale_presence = 0.05; // varies upon grid cell
const double whale_collision_fast = 0.05; // varies on whale size and ship size (refer to Rockwood's modelling)
const double whale_collision_slow=0.025;

module ManagedComponents
	z : [0..2] init 0;
	hit : bool init false;
	[check] t=1 & z=0 -> 1:(z'=1);
	[travel] t=1 & z=1 & !slow -> whale_collision_fast:(hit'=true)+(1-whale_collision_fast):(hit'=false);
	[travel] t=1 & z=1 & slow -> whale_collision_slow:(hit'=true)+(1-whale_collision_slow):(hit'=false);
	[end] t=1 & z=2 -> 1:(z'=2);
endmodule

module EnvironmentMonitor
	k : [0..1] init 0; //0:whale not detected, 1: whale detected
	[monitor] t=2 -> (1-whale_presence):(k'=0) + whale_presence:(k'=1);
endmodule

const double x1; // no whale; which action to take true: resume as normal, false: reduce speed for rest of time
const double x2; // whale; which action to take true: resume as normal, false: reduce speed for rest of time

// slow=false: normal speed
// slow=true: reduced speed

// Once speed is reduced keep to reduced speed for rest of grid cell
module Controller
	slow : bool init false;
	[decide] t=3 & k=0 -> x1:(slow'=true) + (1-x1):(slow'=false);
	[decide] t=3 & k=1 -> x2:(slow'=true) + (1-x2):(slow'=false);
endmodule

module Turn
	t : [1..3] init 1;
	[check] true -> 1:(t'=2);
	[monitor] true -> 1:(t'=3);
	[decide] true -> 1:(t'=1);
endmodule

rewards "time"
	[travel] slow=false : 1;
	[travel] slow=true : 2;
endrewards

rewards "fatality"
	[end] hit & !slow : 0.99; 
	[end] hit & slow : 0.5;
endrewards

rewards "cost"
	[end] hit : 10000;
endrewards

label "collision" = hit=true;
label "done" = z=2;