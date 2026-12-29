#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Description: Sets plane ECM range.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: ECM range <NUMBER> (Default: 1000)
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, 1500] call kolmiJAM_jam_fnc_setECMRange;
 *
 * Public: Yes
 */

params [
    ["_unit", objNull, [objNull]],
    ["_ecmRange", 1000, [0]]
];

[_unit, 1, _ecmRange] call FUNC(setEwsData);
