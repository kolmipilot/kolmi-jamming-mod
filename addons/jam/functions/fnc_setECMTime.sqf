#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Description: Sets plane ECM time.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: ECM time <NUMBER> (Default: 60)
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, 60] call kolmiJAM_jam_fnc_setECMTime;
 *
 * Public: Yes
 */

params [
    ["_unit", objNull, [objNull]],
    ["_ecmTime", 60, [0]]
];

[_unit, 2, _ecmTime] call FUNC(setEwsData);
