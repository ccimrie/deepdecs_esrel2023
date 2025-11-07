dtmc

// Only consider grid cells?
// Use as building block for whole journey?

const double whale_enter = 0.05; // varies upon grid cell
const double whale_remain = 0.95;

const double whale_collision_fast = 0.05; // varies on whale size and ship size (refer to Rockwood's modelling)
const double whale_collision_slow=0.025;

// z=0: check DNN
// z=1: 

module ManagedComponents
	time : [0..112] init 0; // How to increment?
	z : [0..2] init 0;
	[check] t=1 & z=0 -> 1:(z'=2);
	[retry] t=1 & z=2 & slow -> 1:(z'=0);
	[proceed] t=1 & z=2 & !slow -> 1:(z'=3);
	[travel] t=1 & z=3 -> 1:(z'=4);
	[end] t=1 & z=4 -> 1:(z'=4);
endmodule

module EnvironmentMonitor
	k : [0..1] init 0; //0:whale not detected, 1: whale detected
	w : bool init false;
	[monitor] t=2 & slow & w -> (1-whale_remain):(k'=0)&(w'=false) + whale_remain:(k'=1)&(w'=true);
	[monitor] t=2 & slow & !w -> (1-whale_enter):(k'=0)&(w'=true) + whale_enter:(k'=1)&(w'=false);
endmodule

const double x1; // no whale; which action to take true: resume as normal, false: reduce speed for rest of time
const double x2; // whale; which action to take true: resume as normal, false: reduce speed for rest of time

// slow=false: normal speed
// slow=true: reduced speed

// Once speed is reduced keep to reduced speed for rest of grid cell
module Controller
	slow : bool init false;
	[decide] t=3 & k=0 & !slow -> x1:(slow'=true) + (1-x1):(slow'=false);
	[decide] t=3 & k=1 & !slow -> x2:(slow'=true) + (1-x2):(slow'=false);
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

rewards "safety"
	collision : 0.01;
endrewards

rewards "cost"
	
endrewards

label "collision" = z=3 & k=1;
label "done" = z=4;