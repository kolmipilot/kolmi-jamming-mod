#include "..\script_component.hpp"

/*
 * Author: kolmipilot
 *
 * Disables DAS on the plane:
 *   - stops every per-missile tracker (PFHs stored in QGVAR(DasPfhs))
 *   - removes the "IncomingMissile" event handler added in fnc_startDas
 *   - deletes the local "LaunchSite_" markers (createMarkerLocal)
 *
 * Arguments:
 * 0: Plane <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [plane] call kolmiJAM_jam_fnc_stopDas
 */
params ["_plane"];

if (isNull _plane) exitWith {};

// 1) stop trackers and the IncomingMissile handler on whichever client started DAS
[QGVAR(stopDasEvent), [_plane]] call CBA_fnc_globalEvent;

// 2) clear the DAS array
_plane setVariable [QGVAR(dasArray), [], true];

_plane setVariable [QGVAR(DasActive), false, true];
