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
    INSERT INTO [__EFMigrationsHistory] ([MigrationId], [ProductVersion])
    VALUES (N'20261216151712_CreateD1c', N'10.0.1');
END;

COMMIT;
GO

