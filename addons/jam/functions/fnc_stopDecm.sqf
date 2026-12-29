#include "..\script_component.hpp"

/*
 * Author: kolmipilot
 *
 * Disables DECM on the plane without affecting DAS:
 *   - stops every per-missile jammer (PFHs stored in QGVAR(DecmPfhs))
 *   - removes the "IncomingMissile" event handler added in fnc_startDecm
 *   - returns unresolved missiles to TRACKING when DAS is active
 *
 * Arguments:
 * 0: Plane <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [plane] call kolmiJAM_jam_fnc_stopDecm
 */
params ["_plane"];

if (isNull _plane) exitWith {};

// 1) stop trackers and the IncomingMissile handler on whichever client started DECM
[QGVAR(stopDecmEvent), [_plane]] call CBA_fnc_globalEvent;

// 2) hand unresolved missiles back to DAS, or drop them if DAS is off.
// The UI is shared with DAS, so it is left running - it hides itself when no threats remain.
private _dasArray = _plane getVariable [QGVAR(dasArray), []];
if (_plane getVariable [QGVAR(DasActive), false]) then {
    {
        private _state = _x param [4, "TRACKING"];
        if !(_state in ["JAMMED", "DODGED"]) then {
            _x set [4, "TRACKING"];
            _x set [5, 0];
        };
    } forEach _dasArray;
} else {
    _dasArray = _dasArray select {(_x param [4, "TRACKING"]) in ["JAMMED", "DODGED"]};
};
_plane setVariable [QGVAR(dasArray), _dasArray, true];

_plane setVariable [QGVAR(DecmActive), false, true];
