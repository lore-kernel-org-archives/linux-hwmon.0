Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797937866;
	b=G+IFNlFFyVSFXE1xYabLqYTKZUBE409lZuDsp3Jmd8wwLwrqWrfxTlvweR3nMajEDDf7
	 wncEPDW1+gVE8A020HnWREFkC/E7aETsVBgrVi8ybX8tenQOn6k8wT6Jc9vq5vi6cdEoE
	 GXQ9jcoacBYRPpGJhff3LfRC9051QkjVKqX6OjfytA5L5hXKrfA/TlVkKQimsG2InfpDv
	 ulfHBAUoO0/8sUa8u8L34gwXeXn1x/9PNLrnXa3EUhuHaVQqHkpMpDTx+S3vF97Ka0rLq
	 DUuPg4F+ypt9lA5YATqo7j4j/rKj+c28GLaLDluSjYu7yG61ESdSnXS/JaYFP1vTtTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937866;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=flvnxpkR3QaHRqGErVSxjQtypjveL7ybytbYXjAYsCY=;
	b=LPDh6vaP5HjyvduI4Wa5hQNvcML8pGm0EgEODboQWtejpUHS5mmXTb/KlZwK+3alALD0
	 z8z0pGtR4jy+uicKp4+jIEUOzGcJ1N+99L2FkRvIu+k0kROltkZR9YlOlKd7mHTr468VI
	 XJDv+MTsx77fc1+sC/aAgyoaKa/ZTEBPDAh00UqDlqBubR0OEGNU8HKqK2p05/TjSkbIn
	 24Fx02/N3iEh5wLsHWMSd32WB7QNdrpsLN53oQglMbsKi0jrguGEbeHAfz/aaOxv8hUHZ
	 cubwxMDYmzbJCXJEPsVTRKeiiljMsesZXE5hkL4ZvSaQIMrW9G3ua0LznZNZDMr+yNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=JujPr6B6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.25
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012025.outbound.protection.outlook.com [52.101.53.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0BBA606A33E;
	Tue, 22 Dec 2026 11:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0BBA606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=JujPr6B6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UCpYA1VJY0ivpqF5TfCnM7GRUMrgzcW/sVU0lhA9EdbNG9A0eDYXIZ827F4lfZBe0f2lLP6DRT48oGqCKkwKnCVUKRoFiY5QmTG0arRmFSCDkdX7DvyxluMItig9g2ywoycgdYTNrpQqE273HrwoX6kxORkI2cNELL9RqPVBxA6ugzN+4myr40DMKVeYLt4wSNOw0jXt51Z5y8coLfnm9pa31syyIkNoHAEf08PbuZcCVjXEsQH7fe6I0v81wl9ODAjMBAr3dIB8mbREVIgydmBKQw6cAS4n2/yUNzee6zK3R09vZ7O9la3m/dCoyzt2g3urdoJvfhCxeLbOpyHV/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=flvnxpkR3QaHRqGErVSxjQtypjveL7ybytbYXjAYsCY=;
 b=lqrEZc4fb+VNUoYRuAdA4hOgez4WJZzEYrtRDU7o32EBk/QrHUySiMBRkK6cd5DrpwgFGUUBo1WHdp6MD8QCVA5qkWa9+IKyIB2hZ+xdpOLXkqqZjsEDnTkcIKTcsS31C6q7i4lI89iVZZQ0xVGnGWkeG/PgLhQg12dO3BwhP2OutgEXZhS5Mx2SRBO0OalRfgCS8w6OkH4IliQ0ezhEqPaGa3dpzS8NmaBpmbmnn7S2sVF7Mpi26BH7OIqYE7I5upLlAI1Y4zmWXV9BVUQ5qbbYlxblfHXXQDpBW1nMg9ya48zp7td4cAPZgRpec89MTANocBWafQNC1peecvl1lA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=flvnxpkR3QaHRqGErVSxjQtypjveL7ybytbYXjAYsCY=;
 b=JujPr6B6h5AvzySNhTYmqmguYqpG9TbACdkou0bng/9RmAWMSzR8RSDhoFVkhgLgW5MvweQ7FFG0hJwJK/vd6L/IGKyhFhePShqBcX86yS+lyxoudogltTseFqZcl1JhX3A3g8E5LpdG5E2Oqmuc2kwXtL4BQlbZgg2ebD5C6YQ=
Received: from CH5PR02CA0015.namprd02.prod.outlook.com (2603:10b6:610:1ed::9)
 by PH8PR12MB7134.namprd12.prod.outlook.com (2603:10b6:510:22d::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Tue, 22 Dec
 2026 11:10:59 +0000
Received: from CH01EPF000BE942.namprd02.prod.outlook.com
 (2603:10b6:610:1ed:cafe::3e) by CH5PR02CA0015.outlook.office365.com
 (2603:10b6:610:1ed::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 11:10:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH01EPF000BE942.mail.protection.outlook.com (10.167.244.134) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 11:10:59 +0000
Received: from dcsm-trdripper1.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 05:10:54 -0600
From: Akshay Gupta <Akshay.Gupta@amd.com>
To: <linux-hwmon@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
CC: <linux@roeck-us.net>, <robh@kernel.org>, <krzk+dt@kernel.org>,
	<conor+dt@kernel.org>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <arnd@arndb.de>, <gregkh@linuxfoundation.org>,
	<naveenkrishna.chatradhi@amd.com>, <Anand.Umarji@amd.com>, Prathima Lk
	<Prathima.Lk@amd.com>, Akshay Gupta <Akshay.Gupta@amd.com>
Subject: [PATCH v2 2/4] dt-bindings: hwmon: add DIMM thermal sensor properties
Date: Tue, 22 Dec 2026 16:40:10 +0530
Message-ID: <20261222111012.35092-3-Akshay.Gupta@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222111012.35092-1-Akshay.Gupta@amd.com>
References: <20261222111012.35092-1-Akshay.Gupta@amd.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE942:EE_|PH8PR12MB7134:EE_
X-MS-Office365-Filtering-Correlation-Id: 294f7090-5cde-4b0a-b167-08df601c4247
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|7416014|376014|82310400026|23010399003|1800799024|3023799007|10067099003|13003099007|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261022105027099003|261021123027099003|261009223027099003|261102123227099003|11063799006|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	Bb+E1xJRoDAur/p2roQC2P0MBDarkfcOBwOwyKKDPco5t3j7kqfmNZ15FRAvVvFnlzTBvCNYqa7xuR8h/LQ5v+eWvUbG0sdyGVZTGohv7wGfSBRJcYYq654cMuTo83cVkLTObcwSrDQ6qcThgaPooYtt78X13ta8FvcHRqLZ+NZuCdB2eVgBa0VWxqi/0Qo1J6GGEGg3CTpYzusmTmo2WJv/uoudXdGEg9NfshGDBNx2cCrPbpK8+5XiTpMfLNOc+XYSD72hFSciY/6FuJ2kNcQ9WF0ZPy1lr90pOIynUWAAJAndf7wmMunOdThtWUgDBjcmNWYD/nzTb1EN5tfuVayMZAfT+46CCLkhmdGo/1cI1b6zsW5q7HBP8U/WTFzbJSRGSIGMKrQD6ACMtJrdScxF7b7EszGDVpSxPxXk1ACdA2zmTAE4gJPqnqbzulwZWfsY1W9j0az1CQAzTi6Jth7WeQY4HP/G8R2pra9Cm4RX2DVmtfC0LtTNkRCr2WHjizjX3358qzjZ3gnVPxFgXfir2JZGggry4lWVxRiovk6YCiz2Sf8L7QN2D75MqDJhUSiIhrUtOaP3ezndVQJNWgT9A9QCxz/VHs26u3iWlXxuAXJt0hYAycnjbmcXONoPZR1aQanO8xhB5nC8cnmycA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(7416014)(376014)(82310400026)(23010399003)(1800799024)(3023799007)(10067099003)(13003099007)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022105027099003)(261021123027099003)(261009223027099003)(261102123227099003)(11063799006)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	0h36SSqEF5avE2YD2EqarUw4WFP1BnRAlfgvGopsgl1kU//FRTMvdPH4x6mOljHKUgFfFiXrgKkI8TaSqRI2CKzhwOsKg6USg4E6K3Rf3ccZcHrvKeLUvgD+bm+00qrINHTJZOpAosHnzHbFjoaSVskkV5g/ioOAAuD366A3AnNNfG1nETpSqvWKNOV1GrIUKiCrUr61eUFFkt2OH9O6OPauf7Ws6pa34GVeWvbUwSZ7t73NA7s8z/2Ef9ToOUV1wGeSk/w66cpcJTBqFjhex2aDrYv2HsEbZ/fA5qc/PWi0UDAW9EeLjc1qdUJxFSil+ULCSiIKJhkt5g41L+q/d6Et0wCz2V+vR79tXlmx9ktbaPSmUOVoywItMm7Up3elNk0/kz3iRwrTTOwPFwBLBvTIetIQbnrJuaOUAu+1XlyDvdYMIRIxChG2jR1TcZs3
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:10:59.6688
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 294f7090-5cde-4b0a-b167-08df601c4247
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE942.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7134

From: Prathima Lk <Prathima.Lk@amd.com>

The SB-RMI mailbox also reports the temperature of the TS0/TS1 thermal
sensors on each DIMM (command 0x48, Mode 1 DIMM_ADDRESS). Boards differ
in how many DIMMs are fitted per memory channel and which sensors are
populated, so add optional amd,dimms-per-chan and amd,dimm-ids
properties to describe them.

Signed-off-by: Prathima Lk <Prathima.Lk@amd.com>
Signed-off-by: Akshay Gupta <Akshay.Gupta@amd.com>
---
Changes since v1:
- Rename the amd,dpc property to amd,dimms-per-chan, as requested in review
- Remove repeated content from the commit message
 
 .../devicetree/bindings/hwmon/amd,sbrmi.yaml  | 57 +++++++++++++++++--
 1 file changed, 53 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/hwmon/amd,sbrmi.yaml b/Documentation/devicetree/bindings/hwmon/amd,sbrmi.yaml
index 353d81d89bf5..105e5c876812 100644
--- a/Documentation/devicetree/bindings/hwmon/amd,sbrmi.yaml
+++ b/Documentation/devicetree/bindings/hwmon/amd,sbrmi.yaml
@@ -4,9 +4,7 @@
 $id: http://devicetree.org/schemas/hwmon/amd,sbrmi.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: >
-  Sideband Remote Management Interface (SB-RMI) compliant
-  AMD SoC power device.
+title: AMD SoC SB-RMI power and DIMM thermal sensor
 
 maintainers:
   - Akshay Gupta <Akshay.Gupta@amd.com>
@@ -16,7 +14,8 @@ description: |
   interface that reports AMD SoC's Power (normalized Power) using,
   Mailbox Service Request and resembles a typical 8-pin remote power
   sensor's I2C interface to BMC. The power attributes in hwmon
-  reports power in microwatts.
+  reports power in microwatts. The same mailbox also reports the
+  temperature of the TS0/TS1 thermal sensors on each populated DIMM.
 
 properties:
   compatible:
@@ -33,10 +32,58 @@ properties:
       \[open source SoC register reference\]
         https://www.amd.com/en/support/tech-docs?keyword=55898
 
+  amd,dimms-per-chan:
+    $ref: /schemas/types.yaml#/definitions/uint8
+    enum: [1, 2]
+    default: 1
+    description: Number of DIMM slots per memory channel.
+
+  amd,dimm-ids:
+    $ref: /schemas/types.yaml#/definitions/uint8-array
+    minItems: 1
+    maxItems: 32
+    uniqueItems: true
+    description: |
+      Mode 1 SB-RMI DIMM_ADDRESS of each DIMM thermal sensor to report.
+      Encoding: bit[7]=1 (Mode 1), bit[6] sensor (0=TS0, 1=TS1), bit[5]
+      reserved, bit[4] DIMM slot, bit[3:0] memory channel ID. With one DIMM
+      per channel bit[4] is 0; with two, the memory channel ID is 0-7.
+      When absent, the TS0 and TS1 sensors of all 16 DIMMs are reported.
+
 required:
   - compatible
   - reg
 
+allOf:
+  - if:
+      required:
+        - amd,dimms-per-chan
+      properties:
+        amd,dimms-per-chan:
+          const: 2
+    then:
+      properties:
+        amd,dimm-ids:
+          items:
+            oneOf:
+              - minimum: 0x80
+                maximum: 0x87
+              - minimum: 0x90
+                maximum: 0x97
+              - minimum: 0xc0
+                maximum: 0xc7
+              - minimum: 0xd0
+                maximum: 0xd7
+    else:
+      properties:
+        amd,dimm-ids:
+          items:
+            oneOf:
+              - minimum: 0x80
+                maximum: 0x8f
+              - minimum: 0xc0
+                maximum: 0xcf
+
 additionalProperties: false
 
 examples:
@@ -48,6 +95,8 @@ examples:
         sbrmi@3c {
             compatible = "amd,sbrmi";
             reg = <0x3c>;
+            /* TS0 sensors of the DIMMs on memory channels 0-7 */
+            amd,dimm-ids = /bits/ 8 <0x80 0x81 0x82 0x83 0x84 0x85 0x86 0x87>;
         };
     };
 ...
-- 
2.34.1

