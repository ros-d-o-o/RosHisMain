object dmBazeRos: TdmBazeRos
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 356
  Width = 458
  object dbRecepcija: TFDConnection
    ConnectionName = 'DBRECEPC'
    Params.Strings = (
      'Pooled='
      'Database=ROS'
      'User_Name=rcps'
      'Password=rcps'
      'DriverID=Ora')
    FetchOptions.AssignedValues = [evItems, evCursorKind, evAutoFetchAll]
    FetchOptions.CursorKind = ckDefault
    FetchOptions.Items = [fiBlobs, fiDetails]
    FormatOptions.AssignedValues = [fvMapRules]
    FormatOptions.OwnMapRules = True
    FormatOptions.MapRules = <
      item
        SourceDataType = dtDateTimeStamp
        TargetDataType = dtDateTime
      end
      item
        SourceDataType = dtFmtBCD
        TargetDataType = dtDouble
      end
      item
        SourceDataType = dtBCD
        TargetDataType = dtDouble
      end>
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateChngFields, uvUpdateMode, uvLockMode, uvLockPoint, uvLockWait, uvRefreshMode, uvFetchGeneratorsPoint, uvCheckRequired, uvCheckReadOnly, uvCheckUpdatable]
    UpdateOptions.UpdateChangedFields = False
    UpdateOptions.LockWait = True
    UpdateOptions.RefreshMode = rmManual
    UpdateOptions.FetchGeneratorsPoint = gpNone
    UpdateOptions.CheckRequired = False
    UpdateOptions.CheckReadOnly = False
    UpdateOptions.CheckUpdatable = False
    LoginPrompt = False
    Left = 58
    Top = 26
  end
  object dbGastro: TFDConnection
    ConnectionName = 'GASTRO'
    Params.Strings = (
      'Database=ROS'
      'User_Name=gast_golf'
      'Password=gast_golf'
      'DriverID=Ora')
    FetchOptions.AssignedValues = [evItems, evCursorKind, evAutoFetchAll]
    FetchOptions.CursorKind = ckDefault
    FetchOptions.Items = [fiBlobs, fiDetails]
    FormatOptions.AssignedValues = [fvMapRules, fvDefaultParamDataType]
    FormatOptions.OwnMapRules = True
    FormatOptions.MapRules = <
      item
        SourceDataType = dtBCD
        TargetDataType = dtDouble
      end
      item
        SourceDataType = dtFmtBCD
        TargetDataType = dtDouble
      end
      item
        SourceDataType = dtDateTimeStamp
        TargetDataType = dtDateTime
      end>
    ResourceOptions.AssignedValues = [rvAutoReconnect]
    ResourceOptions.AutoReconnect = True
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateChngFields, uvUpdateMode, uvLockMode, uvLockPoint, uvLockWait, uvRefreshMode, uvFetchGeneratorsPoint, uvCheckRequired, uvCheckReadOnly, uvCheckUpdatable]
    UpdateOptions.UpdateChangedFields = False
    UpdateOptions.LockWait = True
    UpdateOptions.RefreshMode = rmManual
    UpdateOptions.FetchGeneratorsPoint = gpNone
    UpdateOptions.CheckRequired = False
    UpdateOptions.CheckReadOnly = False
    UpdateOptions.CheckUpdatable = False
    LoginPrompt = False
    Left = 130
    Top = 28
  end
  object wc: TFDGUIxWaitCursor
    Provider = 'Forms'
    Left = 226
    Top = 92
  end
  object FDMoniRemoteClientLink1: TFDMoniRemoteClientLink
    EventKinds = [ekError, ekCmdPrepare, ekCmdExecute]
    Left = 308
    Top = 10
  end
  object FDPhysOracleDriverLink1: TFDPhysOracleDriverLink
    Left = 360
    Top = 100
  end
  object FDMoniFlatFileClientLink1: TFDMoniFlatFileClientLink
    EventKinds = [ekError, ekCmdPrepare, ekCmdExecute]
    Left = 376
    Top = 52
  end
  object FDPhysODBCDriverLink1: TFDPhysODBCDriverLink
    ODBCDriver = 'SQL Server'
    Left = 306
    Top = 150
  end
  object FDPhysMSSQLDriverLink1: TFDPhysMSSQLDriverLink
    Left = 74
    Top = 104
  end
end
