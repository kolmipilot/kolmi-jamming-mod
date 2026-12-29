#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Description: Sets if the plane class has EWS.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Has EWS <BOOL> (Default: true)
 *
 * Return Value:
 * None
 *
 * Public: Yes
 */

params [
    ["_unit", objNull, [objNull]],
    ["_hasEWS", true, [true]]
];

[_unit, 4, _hasEWS] call FUNC(setEwsData);
