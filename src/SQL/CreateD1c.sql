BEGIN TRANSACTION;
IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261216151712_CreateD1c'
)
BEGIN
    CREATE TABLE [tbl_D1cs] (
        [FormId] int NOT NULL IDENTITY,
        [PacketId] int NOT NULL,
        [Status] nvarchar(20) NOT NULL,
        [FRMDATE] datetime2 NOT NULL,
        [INITIALS] nvarchar(3) NOT NULL,
        [LANG] int NULL,
        [MODE] int NULL,
        [RMREASON] int NULL,
        [RMMODE] int NULL,
        [NOT] int NULL,
        [ADMIN] int NULL,
        [DXPLSMABIO] int NULL,
        [DXPTAU217] bit NULL,
        [PTAU217RS] int NULL,
        [PT217ANLYS] int NULL,
        [PT217INT] int NULL,
        [DXPCPT217] bit NULL,
        [PCPT217RS] int NULL,
        [PCPT217INT] int NULL,
        [DXOTHPLSMA] bit NULL,
        [DXOTHPLSMX] nvarchar(60) NULL,
        [OTHPLSMARS] int NULL,
        [OPLSMANLYS] int NULL,
        [OPLSMAINT] int NULL,
        [DXCSFBIO] int NULL,
        [DXPT181AB] bit NULL,
        [PT181ABRS] int NULL,
        [PT181ABAYS] int NULL,
        [PT181ABINT] int NULL,
        [DXTTABETA] bit NULL,
        [TTABETARS] int NULL,
        [TTABETAINT] int NULL,
        [DXAB42AB40] bit NULL,
        [AB42AB40RS] int NULL,
        [AB42AB40AY] int NULL,
        [AB42AB40IT] int NULL,
        [DXOTHCSF] bit NULL,
        [DXOTHCSFX] nvarchar(60) NULL,
        [OTHCSFRS] int NULL,
        [OCSFANLYS] int NULL,
        [OCSFINT] int NULL,
        [DXAPET] int NULL,
        [APETRS] int NULL,
        [APETVIS] bit NULL,
        [APETQUANT] bit NULL,
        [APETANLYS] int NULL,
        [APETINT] int NULL,
        [DXTAUPET] int NULL,
        [TPETMTLRS] int NULL,
        [TPETMTLVIS] bit NULL,
        [TPETMTLQNT] bit NULL,
        [TPETMTLAYS] int NULL,
        [TPETNEORS] int NULL,
        [TPETNEOVIS] bit NULL,
        [TPETNEOQNT] bit NULL,
        [TPETNEOAYS] int NULL,
        [DXTAUPTINT] int NULL,
        [INFORISCH] int NULL,
        [IMGRSINF] bit NULL,
        [IMGRSINFLC] bit NULL,
        [IMGRSINFCT] bit NULL,
        [IMGRSMICR] bit NULL,
        [IMGRSWMH] bit NULL,
        [IMGRSSPSID] bit NULL,
        [IMGRSOTH] bit NULL,
        [IMGRSOTHX] nvarchar(60) NULL,
        [IMGRSINT] int NULL,
        [DXASYN] int NULL,
        [ASYNRS] int NULL,
        [ASYNASSAY] int NULL,
        [ASYNASSAYX] nvarchar(60) NULL,
        [ASYNANLYSX] nvarchar(60) NULL,
        [ASYNINT] int NULL,
        [AACRITMET] int NULL,
        [CR1APET] bit NULL,
        [CR1PTAU217] bit NULL,
        [CR1PCPT217] bit NULL,
        [CR1PT181AB] bit NULL,
        [CR1TTABETA] bit NULL,
        [C1AB42AB40] bit NULL,
        [CR1OTH] bit NULL,
        [CR1OTHX] nvarchar(60) NULL,
        [BIOSTAGE] int NULL,
        [CLINSTAGE] int NULL,
        [CreatedAt] datetime2 NOT NULL,
        [CreatedBy] nvarchar(max) NOT NULL,
        [ModifiedBy] nvarchar(max) NULL,
        [DeletedBy] nvarchar(max) NULL,
        [IsDeleted] bit NOT NULL,
        CONSTRAINT [PK_tbl_D1cs] PRIMARY KEY ([FormId]),
        CONSTRAINT [FK_tbl_D1cs_tbl_Packets_PacketId] FOREIGN KEY ([PacketId]) REFERENCES [tbl_Packets] ([PacketId]) ON DELETE CASCADE
    );
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261216151712_CreateD1c'
)
BEGIN
    CREATE UNIQUE INDEX [IX_tbl_D1cs_PacketId] ON [tbl_D1cs] ([PacketId]);
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261216151712_CreateD1c'
)
BEGIN

                    CREATE OR ALTER VIEW [dbo].[vw_FormStatuses]
                    AS
                    SELECT a1.[FormId], a1.[PacketId], a1.[Status], a1.[FRMDATE], a1.[INITIALS], a1.[LANG], a1.[MODE], a1.[RMMODE], a1.[RMREASON], a1.[NOT], a1.[ADMIN], 'A1' as Kind, a1.[CreatedAt], a1.[CreatedBy], a1.[ModifiedBy], a1.[DeletedBy], a1.[IsDeleted]
                    FROM dbo.tbl_A1s as a1
                    UNION
                    SELECT a1a.[FormId], a1a.[PacketId], a1a.[Status], a1a.[FRMDATE], a1a.[INITIALS], a1a.[LANG], a1a.[MODE], a1a.[RMMODE], a1a.[RMREASON], a1a.[NOT], a1a.[ADMIN], 'A1a' as Kind, a1a.[CreatedAt], a1a.[CreatedBy], a1a.[ModifiedBy], a1a.[DeletedBy], a1a.[IsDeleted]
                    FROM dbo.tbl_A1as as a1a
                    UNION
                    SELECT a2.[FormId], a2.[PacketId], a2.[Status], a2.[FRMDATE], a2.[INITIALS], a2.[LANG], a2.[MODE], a2.[RMMODE], a2.[RMREASON], a2.[NOT], a2.[ADMIN], 'A2' as Kind, a2.[CreatedAt], a2.[CreatedBy], a2.[ModifiedBy], a2.[DeletedBy], a2.[IsDeleted]
                    FROM dbo.tbl_A2s as a2
                    UNION
                    SELECT a3.[FormId], a3.[PacketId], a3.[Status], a3.[FRMDATE], a3.[INITIALS], a3.[LANG], a3.[MODE], a3.[RMMODE], a3.[RMREASON], a3.[NOT], a3.[ADMIN], 'A3' as Kind, a3.[CreatedAt], a3.[CreatedBy], a3.[ModifiedBy], a3.[DeletedBy], a3.[IsDeleted]
                    FROM dbo.tbl_A3s as a3
                    UNION
                    SELECT a4.[FormId], a4.[PacketId], a4.[Status], a4.[FRMDATE], a4.[INITIALS], a4.[LANG], a4.[MODE], a4.[RMMODE], a4.[RMREASON], a4.[NOT], a4.[ADMIN], 'A4' as Kind, a4.[CreatedAt], a4.[CreatedBy], a4.[ModifiedBy], a4.[DeletedBy], a4.[IsDeleted]
                    FROM dbo.tbl_A4s as a4
                    UNION
                    SELECT a4a.[FormId], a4a.[PacketId], a4a.[Status], a4a.[FRMDATE], a4a.[INITIALS], a4a.[LANG], a4a.[MODE], a4a.[RMMODE], a4a.[RMREASON], a4a.[NOT], a4a.[ADMIN], 'A4a' as Kind, a4a.[CreatedAt], a4a.[CreatedBy], a4a.[ModifiedBy], a4a.[DeletedBy], a4a.[IsDeleted]
                    FROM dbo.tbl_A4as as a4a
                    UNION
                    SELECT a5d2.[FormId], a5d2.[PacketId], a5d2.[Status], a5d2.[FRMDATE], a5d2.[INITIALS], a5d2.[LANG], a5d2.[MODE], a5d2.[RMMODE], a5d2.[RMREASON], a5d2.[NOT], a5d2.[ADMIN], 'A5D2' as Kind, a5d2.[CreatedAt], a5d2.[CreatedBy], a5d2.[ModifiedBy], a5d2.[DeletedBy], a5d2.[IsDeleted]
                    FROM dbo.tbl_A5D2s as a5d2
                    UNION
                    SELECT b1.[FormId], b1.[PacketId], b1.[Status], b1.[FRMDATE], b1.[INITIALS], b1.[LANG], b1.[MODE], b1.[RMMODE], b1.[RMREASON], b1.[NOT], b1.[ADMIN], 'B1' as Kind, b1.[CreatedAt], b1.[CreatedBy], b1.[ModifiedBy], b1.[DeletedBy], b1.[IsDeleted]
                    FROM dbo.tbl_B1s as b1
                    UNION
                    SELECT b3.[FormId], b3.[PacketId], b3.[Status], b3.[FRMDATE], b3.[INITIALS], b3.[LANG], b3.[MODE], b3.[RMMODE], b3.[RMREASON], b3.[NOT], b3.[ADMIN], 'B3' as Kind, b3.[CreatedAt], b3.[CreatedBy], b3.[ModifiedBy], b3.[DeletedBy], b3.[IsDeleted]
                    FROM dbo.tbl_B3s as b3
                    UNION
                    SELECT b4.[FormId], b4.[PacketId], b4.[Status], b4.[FRMDATE], b4.[INITIALS], b4.[LANG], b4.[MODE], b4.[RMMODE], b4.[RMREASON], b4.[NOT], b4.[ADMIN], 'B4' as Kind, b4.[CreatedAt], b4.[CreatedBy], b4.[ModifiedBy], b4.[DeletedBy], b4.[IsDeleted]
                    FROM dbo.tbl_B4s as b4
                    UNION
                    SELECT b5.[FormId], b5.[PacketId], b5.[Status], b5.[FRMDATE], b5.[INITIALS], b5.[LANG], b5.[MODE], b5.[RMMODE], b5.[RMREASON], b5.[NOT], b5.[ADMIN], 'B5' as Kind, b5.[CreatedAt], b5.[CreatedBy], b5.[ModifiedBy], b5.[DeletedBy], b5.[IsDeleted]
                    FROM dbo.tbl_B5s as b5
                    UNION
                    SELECT b6.[FormId], b6.[PacketId], b6.[Status], b6.[FRMDATE], b6.[INITIALS], b6.[LANG], b6.[MODE], b6.[RMMODE], b6.[RMREASON], b6.[NOT], b6.[ADMIN], 'B6' as Kind, b6.[CreatedAt], b6.[CreatedBy], b6.[ModifiedBy], b6.[DeletedBy], b6.[IsDeleted]
                    FROM dbo.tbl_B6s as b6
                    UNION
                    SELECT b7.[FormId], b7.[PacketId], b7.[Status], b7.[FRMDATE], b7.[INITIALS], b7.[LANG], b7.[MODE], b7.[RMMODE], b7.[RMREASON], b7.[NOT], b7.[ADMIN], 'B7' as Kind, b7.[CreatedAt], b7.[CreatedBy], b7.[ModifiedBy], b7.[DeletedBy], b7.[IsDeleted]
                    FROM dbo.tbl_B7s as b7
                    UNION
                    SELECT b8.[FormId], b8.[PacketId], b8.[Status], b8.[FRMDATE], b8.[INITIALS], b8.[LANG], b8.[MODE], b8.[RMMODE], b8.[RMREASON], b8.[NOT], b8.[ADMIN], 'B8' as Kind, b8.[CreatedAt], b8.[CreatedBy], b8.[ModifiedBy], b8.[DeletedBy], b8.[IsDeleted]
                    FROM dbo.tbl_B8s as b8
                    UNION
                    SELECT b9.[FormId], b9.[PacketId], b9.[Status], b9.[FRMDATE], b9.[INITIALS], b9.[LANG], b9.[MODE], b9.[RMMODE], b9.[RMREASON], b9.[NOT], b9.[ADMIN], 'B9' as Kind, b9.[CreatedAt], b9.[CreatedBy], b9.[ModifiedBy], b9.[DeletedBy], b9.[IsDeleted]
                    FROM dbo.tbl_B9s as b9
                    UNION
                    SELECT c2.[FormId], c2.[PacketId], c2.[Status], c2.[FRMDATE], c2.[INITIALS], c2.[LANG], c2.[MODE], c2.[RMMODE], c2.[RMREASON], c2.[NOT], c2.[ADMIN], 'C2' as Kind, c2.[CreatedAt], c2.[CreatedBy], c2.[ModifiedBy], c2.[DeletedBy], c2.[IsDeleted]
                    FROM dbo.tbl_C2s as c2
                    UNION
                    SELECT d1a.[FormId], d1a.[PacketId], d1a.[Status], d1a.[FRMDATE], d1a.[INITIALS], d1a.[LANG], d1a.[MODE], d1a.[RMMODE], d1a.[RMREASON], d1a.[NOT], d1a.[ADMIN], 'D1a' as Kind, d1a.[CreatedAt], d1a.[CreatedBy], d1a.[ModifiedBy], d1a.[DeletedBy], d1a.[IsDeleted]
                    FROM dbo.tbl_D1as as d1a
                    UNION
                    SELECT d1b.[FormId], d1b.[PacketId], d1b.[Status], d1b.[FRMDATE], d1b.[INITIALS], d1b.[LANG], d1b.[MODE], d1b.[RMMODE], d1b.[RMREASON], d1b.[NOT], d1b.[ADMIN], 'D1b' as Kind, d1b.[CreatedAt], d1b.[CreatedBy], d1b.[ModifiedBy], d1b.[DeletedBy], d1b.[IsDeleted]
                    FROM dbo.tbl_D1bs as d1b
                    UNION
                    SELECT d1c.[FormId], d1c.[PacketId], d1c.[Status], d1c.[FRMDATE], d1c.[INITIALS], d1c.[LANG], d1c.[MODE], d1c.[RMMODE], d1c.[RMREASON], d1c.[NOT], d1c.[ADMIN], 'D1c' as Kind, d1c.[CreatedAt], d1c.[CreatedBy], d1c.[ModifiedBy], d1c.[DeletedBy], d1c.[IsDeleted]
                    FROM dbo.tbl_D1cs as d1c
                
END;

IF NOT EXISTS (
    SELECT * FROM [__EFMigrationsHistory]
    WHERE [MigrationId] = N'20261216151712_CreateD1c'
)
BEGIN
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261216151712_CreateD1c', N'10.0.1');
END;

COMMIT;
GO

