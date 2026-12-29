#include "..\script_component.hpp"
/*
 * Author: kolmipilot
 * Stores one per-class EWS value. Server only, the result is broadcast to all clients.
 * Entry format: [class, range, time, cooldown, enabled]. A value of -1 means "use the CBA setting".
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Index in the entry <NUMBER>
 * 2: Value <NUMBER or BOOL>
 *
 * Return Value:
 * None
 *
 * Example:
 * [plane, 1, 5000] call kolmiJAM_jam_fnc_setEwsData
 *
 * Public: No
 */

params ["_unit", "_dataIndex", "_value"];

if (!isServer || {isNull _unit}) exitWith {};

private _unitClass = typeOf _unit;
private _ewsUnits = missionNamespace getVariable [QGVAR(ewsUnits), []];
private _index = _ewsUnits findIf {(_x select 0) isEqualTo _unitClass};

if (_index == -1) then {
    _index = _ewsUnits pushBack [_unitClass, -1, -1, -1, false];
};
(_ewsUnits select _index) set [_dataIndex, _value];

missionNamespace setVariable [QGVAR(ewsUnits), _ewsUnits, true];
TRACE_1("ews data",_ewsUnits);
