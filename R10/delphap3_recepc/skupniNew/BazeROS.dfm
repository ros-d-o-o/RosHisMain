object dmBazeRos: TdmBazeRos
  OnCreate = dmBazeFaktureCreate
  Height = 334
  Width = 574
  object Timer: TTimer
    Enabled = False
    Interval = 60000
    Left = 202
    Top = 30
  end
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
        SourceDataType = dtFmtBCD
        TargetDataType = dtDouble
      end
      item
        SourceDataType = dtBCD
        TargetDataType = dtDouble
      end>
    ResourceOptions.AssignedValues = [rvCmdExecMode]
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateChngFields, uvUpdateMode, uvLockMode, uvLockPoint, uvLockWait, uvRefreshMode, uvFetchGeneratorsPoint, uvCheckRequired, uvCheckReadOnly, uvCheckUpdatable]
    UpdateOptions.UpdateChangedFields = False
    UpdateOptions.LockWait = True
    UpdateOptions.RefreshMode = rmManual
    UpdateOptions.FetchGeneratorsPoint = gpNone
    UpdateOptions.CheckRequired = False
    UpdateOptions.CheckReadOnly = False
    UpdateOptions.CheckUpdatable = False
    LoginPrompt = False
    Left = 40
    Top = 34
  end
  object dbGastro: TFDConnection
    ConnectionName = 'GASTRO'
    Params.Strings = (
      'Database=ROS'
      'User_Name=gastalpinea'
      'Password=gastalpinea'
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
    Left = 254
    Top = 92
  end
  object FDPhysMSSQLDriverLink1: TFDPhysMSSQLDriverLink
    Left = 74
    Top = 104
  end
  object FDPhysODBCDriverLink1: TFDPhysODBCDriverLink
    ODBCDriver = 'SQL Server'
    Left = 214
    Top = 112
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
  object FDMoniRemoteClientLink1: TFDMoniRemoteClientLink
    EventKinds = [ekError, ekCmdExecute]
    Left = 308
    Top = 10
  end
  object dbfakt: TFDConnection
    ConnectionName = 'FAKTURE'
    Params.Strings = (
      'Database=ROS'
      'User_Name=gastalpinea'
      'Password=gastalpinea'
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
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateChngFields, uvUpdateMode, uvLockMode, uvRefreshMode, uvCheckRequired, uvCheckReadOnly, uvCheckUpdatable]
    UpdateOptions.UpdateChangedFields = False
    UpdateOptions.RefreshMode = rmManual
    UpdateOptions.CheckRequired = False
    UpdateOptions.CheckReadOnly = False
    UpdateOptions.CheckUpdatable = False
    LoginPrompt = False
    Left = 46
    Top = 188
  end
  object dbgksk: TFDConnection
    ConnectionName = 'DBGKSK'
    Params.Strings = (
      'Database=ROS'
      'User_Name=gastalpinea'
      'Password=gastalpinea'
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
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateChngFields, uvUpdateMode, uvLockMode, uvRefreshMode, uvCheckRequired, uvCheckReadOnly, uvCheckUpdatable]
    UpdateOptions.UpdateChangedFields = False
    UpdateOptions.RefreshMode = rmManual
    UpdateOptions.CheckRequired = False
    UpdateOptions.CheckReadOnly = False
    UpdateOptions.CheckUpdatable = False
    LoginPrompt = False
    Left = 136
    Top = 186
  end
  object dbZdravstvo: TFDConnection
    ConnectionName = 'DBZDR'
    Params.Strings = (
      'Database=ROS'
      'User_Name=gastalpinea'
      'Password=gastalpinea'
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
    UpdateOptions.AssignedValues = [uvEDelete, uvEInsert, uvEUpdate, uvUpdateChngFields, uvUpdateMode, uvLockMode, uvRefreshMode, uvCheckRequired, uvCheckReadOnly, uvCheckUpdatable]
    UpdateOptions.UpdateChangedFields = False
    UpdateOptions.RefreshMode = rmManual
    UpdateOptions.CheckRequired = False
    UpdateOptions.CheckReadOnly = False
    UpdateOptions.CheckUpdatable = False
    LoginPrompt = False
    Left = 244
    Top = 184
  end
  object Conn: TFDConnection
    ConnectionName = 'DB_ZAHTEVNI_SQL'
    Params.Strings = (
      'Password=rcps'
      'User_Name=rcps'
      'Database=ROS'
      'DriverID=Ora')
    FormatOptions.AssignedValues = [fvMapRules]
    FormatOptions.OwnMapRules = True
    FormatOptions.MapRules = <
      item
        SourceDataType = dtFmtBCD
        TargetDataType = dtDouble
      end
      item
        SourceDataType = dtBCD
        TargetDataType = dtDouble
      end>
    LoginPrompt = False
    Left = 368
    Top = 200
  end
  object FDGUIxAsyncExecuteDialog1: TFDGUIxAsyncExecuteDialog
    Provider = 'Forms'
    Left = 448
    Top = 256
  end
end
