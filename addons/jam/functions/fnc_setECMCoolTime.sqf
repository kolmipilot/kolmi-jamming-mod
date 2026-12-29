#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Description: Sets plane ECM Cool time.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: ECM Cool time <NUMBER> (Default: 90)
 *
 * Return Value:
 * None
 *
 * Example:
 * [player, 90] call kolmiJAM_jam_fnc_setECMCoolTime;
 *
 * Public: Yes
 */

params [
    ["_unit", objNull, [objNull]],
    ["_ecmCoolTime", 90, [0]]
];

[_unit, 3, _ecmCoolTime] call FUNC(setEwsData);
