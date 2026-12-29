#include "script_component.hpp"

missionNamespace setVariable [QGVAR(ewsPlanesList), [GVAR(ewsPlanes), "CfgVehicles"] call FUNC(getList), true];

if (hasInterface) then {
    [{
        private _edenPlanes = (missionNamespace getVariable [QGVAR(ewsUnits), []]) select {_x select 4};
        private _planes = GVAR(ewsPlanesList) + (_edenPlanes apply {_x select 0});
        _planes = _planes arrayIntersect _planes; // one set of actions per class
        {
        diag_log format ["Adding eventhandler init for %1",_x];
        [_x, "Init", {
            params ["_unit"];
            diag_log format ["eventhandler init called %1",_unit];
            _unit addAction [
                "[S-J] OVRD",
                {
                    params ["_target", "_caller", "_actionId", "_arguments"];
                    _target call FUNC(startJamming);
                },
                [], 6, false, false, "",
                "(_this in _target) && !(_target getVariable [""kolmiJAM_jam_EwsActive"", false])"
            ];
            _unit addAction [
                "[DAS] OPR",
                {
                    params ["_target", "_caller", "_actionId", "_arguments"];
                    _target call FUNC(startDas);
                },
                [], 6, false, false, "",
                "(_this in _target) && !(_target getVariable [""kolmiJAM_jam_DasActive"", false])"
            ];
            _unit addAction [
                "[DAS] OFF",
                {
                    params ["_target", "_caller", "_actionId", "_arguments"];
                    _target call FUNC(stopDas);
                },
                [], 6, false, false, "",
                "(_this in _target) && (_target getVariable [""kolmiJAM_jam_DasActive"", false])"
            ];
            _unit addAction [
                "[DECM] AUTO",
                {
                    params ["_target", "_caller", "_actionId", "_arguments"];
                    _target call FUNC(startDecm);
                },
                [], 6, false, false, "",
                "(_this in _target) && !(_target getVariable [""kolmiJAM_jam_DecmActive"", false])"
            ];
            _unit addAction [
                "[DECM] STBY",
                {
                    params ["_target", "_caller", "_actionId", "_arguments"];
                    _target call FUNC(stopDecm);
                },
                [], 6, false, false, "",
                "(_this in _target) && (_target getVariable [""kolmiJAM_jam_DecmActive"", false])"
            ];
        }, false, [], true] call CBA_fnc_addClassEventHandler;
    } forEach _planes;
    TRACE_1("adding actiosn to planes",_planes)
    }] call CBA_fnc_execNextFrame;

};

// Handler ids are only valid on the client that started the system, so every client cleans up its own
[QGVAR(stopDasEvent), {
    params ["_plane"];
    {
        [_x] call CBA_fnc_removePerFrameHandler;
    } forEach (_plane getVariable [QGVAR(DasPfhs), []]);
    _plane setVariable [QGVAR(DasPfhs), []];

    private _handlerId = _plane getVariable [QGVAR(DasId), -1];
    if (_handlerId >= 0) then {
        _plane removeEventHandler ["IncomingMissile", _handlerId];
        _plane setVariable [QGVAR(DasId), -1];
    };

    private _markerPrefix = format ["LaunchSite_%1_", netId _plane];
    {
        deleteMarkerLocal _x;
    } forEach (allMapMarkers select {(_x find _markerPrefix) == 0});
}] call CBA_fnc_addEventHandler;

[QGVAR(stopDecmEvent), {
    params ["_plane"];
    {
        [_x] call CBA_fnc_removePerFrameHandler;
    } forEach (_plane getVariable [QGVAR(DecmPfhs), []]);
    _plane setVariable [QGVAR(DecmPfhs), []];

    private _handlerId = _plane getVariable [QGVAR(DecmId), -1];
    if (_handlerId >= 0) then {
        _plane removeEventHandler ["IncomingMissile", _handlerId];
        _plane setVariable [QGVAR(DecmId), -1];
    };
}] call CBA_fnc_addEventHandler;

[QGVAR(disableSensorEvent), {
    params ["_unit", "_componentName"];
    if (local _unit) then {
        _unit enableVehicleSensor [_componentName, false];
    };
}] call CBA_fnc_addEventHandler;

[QGVAR(restoreSensorEvent), {
    params ["_unit", "_componentName"];
    if (local _unit) then {
        _unit enableVehicleSensor [_componentName, true];
    };
}] call CBA_fnc_addEventHandler;
