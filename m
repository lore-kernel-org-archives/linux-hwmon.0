Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797937852;
	b=zOPjJLUQDjvOZJ2GPuf/ZUwHDLwJoLMxspn252fQTxD/hQyVV90mlUhBpn+N3RTYIPBh
	 zFGRMfOlLvH5ytZ90go/fbrjuH6I1Fl/1Lb+JQC4qKzHA2eoEWrgkiHMHvbW5jsQkQVjJ
	 en6eGgzNod0DbYMLeZm5a4DtxqMx2/QRevNNFEeT8s5CjDbUfsPr5YF58WtLe6GRIC+BM
	 PDKoW+h6A5X1Ek4tEZCUv+Y0FeIL5xy/X4t4KWhIz1OU5Zu6P6/7pDMC9VhDH+zDl8+zN
	 tekOYHhg0Wxohs79i6KcBmNRSL9Q2K0X2xMyP6n4+j6PfE0T4s50D+s4AX2A643kzqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937852;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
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
	bh=tpQvBOAjZTUVzKBvdvSBMKkSJxMeFdAricqA1ECWn+o=;
	b=fVUpJ715EJvXrxAsLLHiVXuHhqA+d54TCT90IOjaD5QN4uglavZVgKKxy9zZEyxMH2fF
	 iuVgloImoMGzXbHNSieJ9xLBrpw/taHFBosYVNUSnNoObWSb0TurKUl60OcKuS/Dp2b7u
	 ZK1721TlElyGkVsPzgp+tQ1TmitJMQ4q29neT67So6FOa9DG8aTc39pMjxOv+9cmQScW1
	 SVxfxNgPLC9Rw0DE+9teA1zXrPuyLU+UXiRWowMRY1J3hDQra3GQF+IxT/eWLiM0eJpLj
	 HHgZcwHD58vsecaylij+lrUahj8zvseu5nuQRczj2pvC+yJel1AonJ6k7XawNhiU2tQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=p6ap7yS2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.53
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010053.outbound.protection.outlook.com [40.93.198.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD38606A31A;
	Tue, 22 Dec 2026 11:10:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAD38606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=p6ap7yS2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zQqhOw1XeHhoNuSnmeQJCmWOXvGfRB9/FcJi3Ukt4eIKvRrt2M0Qf4HLd2kwZRJlJz4IfOe2QxwyVhDadFwAMWyKOKENhSD0ogzqWEz1VIzNCq2Qt+h3tg0C4a05RzFYo1F7HTLblEo+M7vbQ6ZXHuwt+Qm19TG15BVDv8YpDrcVXdm4bxJ6oLMPK172oM5Oo91UhGo2DX1gSyhsBSuUCIwqDi/zuaIWpR1AnTWKOq5aEmoX8XQv+UHTe4vRb7s/TbxD0trOjxDmrCjC/zjQWpW/nrNyXquaaXT8LclOPeJhkkNmpj3b2mZhwDeNXCTxK56Lh9McOWzXCga1fAAVPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tpQvBOAjZTUVzKBvdvSBMKkSJxMeFdAricqA1ECWn+o=;
 b=bLESYLG1qmVdPbON+zEhot/TggukNAkrrRdwpCPSUyte49uLCxH73Bx1WJSKKYmsrsaDqI9+qDBaIF/wSAecoUD32GLC5NkOZHTv37ksHNz04d7fjtv6z/JXsmxESkAtsPSJtK1wrWXIBbJGXUEs6DqNaBgMIFw2wLo3f6yiKNivWVN3urVO3NuKZGDVjU/hG50rL4DDgsay/4p8Co2bQ57Web00vaGViFgIW2ITVYqd50rPktCtu7PRsr+MIhyF7xc1DdLJluPB5vuMK4IX39/xBJfjcCKnvqVG4M6ry3yAJCD2wTZkIHIOLzfM07LyM/BbTxICkuabNPItsmuiKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tpQvBOAjZTUVzKBvdvSBMKkSJxMeFdAricqA1ECWn+o=;
 b=p6ap7yS2sfd+zgTfm5YwQGfv/I4KF67a9dtUoYlslPUagwzhx7xK7BHkaaZgsfwuadwVxtFmDXCL4Hj1kif0gBA89FAjYtlXOysPcaIJRhjY5WQyEtp8XIM0iecqH7EA/+N5bDXac+YdiXO7uJkhgjtRzhkR4IVYhTl/AbUt8ko=
Received: from CH5PR04CA0009.namprd04.prod.outlook.com (2603:10b6:610:1f4::15)
 by MW4PR12MB7432.namprd12.prod.outlook.com (2603:10b6:303:22d::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 11:10:47 +0000
Received: from CH01EPF000BE947.namprd02.prod.outlook.com
 (2603:10b6:610:1f4:cafe::10) by CH5PR04CA0009.outlook.office365.com
 (2603:10b6:610:1f4::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 11:10:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH01EPF000BE947.mail.protection.outlook.com (10.167.244.139) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 22 Dec 2026 11:10:47 +0000
Received: from dcsm-trdripper1.amd.com (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 05:10:43 -0600
From: Akshay Gupta <Akshay.Gupta@amd.com>
To: <linux-hwmon@vger.kernel.org>, <devicetree@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>
CC: <linux@roeck-us.net>, <robh@kernel.org>, <krzk+dt@kernel.org>,
	<conor+dt@kernel.org>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <arnd@arndb.de>, <gregkh@linuxfoundation.org>,
	<naveenkrishna.chatradhi@amd.com>, <Anand.Umarji@amd.com>, Akshay Gupta
	<Akshay.Gupta@amd.com>
Subject: [PATCH v2 0/4] misc: amd-sbi: add DIMM thermal sensors to sbrmi
Date: Tue, 22 Dec 2026 16:40:08 +0530
Message-ID: <20261222111012.35092-1-Akshay.Gupta@amd.com>
X-Mailer: git-send-email 2.34.1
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
X-MS-TrafficTypeDiagnostic: CH01EPF000BE947:EE_|MW4PR12MB7432:EE_
X-MS-Office365-Filtering-Correlation-Id: 8d1cc1d3-74d7-45fa-516d-08df601c3afe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|7416014|376014|11063799006|56012099006|6133799003|18002099003|261028144727099003|261026140227099003|261021123027099003|261026121527099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	QkIKm2rix+we2NnUzNOdAqc6xaJgKZJTUZKhyxjWNFTbJ5S5JsWI9YRbVh7LXkeWAwuUEl5xiRMjakRTRM6Qeqxk60oSRp2xjJaz/NKWmqZUpBzwapZkNdPBEHgx80jkc+fl04dUAIauZo3tt3kU5R8r/Ky0QmTagVqiNZQr7MopxrsSy2Md+o+T2hTzBwDgo5kUkk2AyV8PPxnx5c44mDd3OAGflrg2e6Ur+2U4WKDXv1sd94rvEIImX3FcGBIxe/XgOUwUPtAKbPABfb+4B5F9E1MmelQK5izXLxaKFEG7jyqT1XQ51/e3RkaijT/LHnIUBKh30TBSuDP3cE+lvq47uA/Jz6/n+fA8f8lAZnsLBNREOx9Tu2GrsDgA7MyMN4dwQHIAXhNUtfyyiZXDB4KQ3v1wMfK33UOjAf5pgGUJkV6sJMVz3OkrcfxlUqczFA1ZUzPXWAyKHUUIJild4WTdWBOISScjnvK4/sfS2cCReA60/gvdcJaAdFIkg+mpDUI89K/l1LxMM85BrCLaguKkml235J6gF5hXoW37ptVNOalKTs8QUkmIjO4xlj13poja+sJn1VaGFB/KIDyogYilPi9btbfJNjtTCntEkaLAjTcvq4z1trH1cSG0iACFWDCCEfiAl6mwW4xQfmvK61kwrNL94cS0ztSAFSGzgiN46VcNPalPWlaBzEm+iFxAy67HZn1UzPnC3oT4frqdsA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(7416014)(376014)(11063799006)(56012099006)(6133799003)(18002099003)(261028144727099003)(261026140227099003)(261021123027099003)(261026121527099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	EsuXgRyGANDe+3qErPSGkipbu3i8iItzmlhudqeYdC3vNYTrhfTptErbUEvN+tQDihZFrXKZLirvHIWbvkFsX/VDrt/6p4Hyi5ha7tsXEFItu6Qb6dgvaWPlpYvoQpeOn3HyJda6JM4M0CxZrkvJ9pbHGPjYFVLKIjrpbL/JHBqlPfyzmXXI1GGLo0GQULUBmI5qm7QbOT9ABqjtS+XH/EPkvrtqHlznBasldExks9vtGtLvjoyML25dn1rfqJeVwVclsQKW0kQNzkhhtfkvguz61RyX4L10PHN+I6LFP/qPHZiFWbj2DV/6ICu2D2TfqcgWaucKbgL7ocBUP74SNWmEjMQmqJNzD4mM6mu6s/z8NnKmx+QAAWGt45r4quANBJYoDz/ouSk9aJx4Nny3lr+y1zuDUhVJyzCLC0j9W9Z5ohCdCadVQvjE5b5f4yxQ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 11:10:47.4388
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d1cc1d3-74d7-45fa-516d-08df601c3afe
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE947.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7432

The sbrmi hwmon device reports socket power. SB-RMI can also read the
TS0 and TS1 thermal sensors on each DIMM, which a BMC needs beside the
power attributes. This series reports those sensors as temperature
channels on the same hwmon device.

The read is mailbox command 0x48 with a Mode 1 DIMM_ADDRESS:

  bit[7]   1 (Mode 1)
  bit[6]   sensor select (0 = TS0, 1 = TS1)
  bit[5]   reserved
  bit[4]   DIMM slot
  bit[3:0] memory channel

Up to 16 DIMMs are reported, two sensors each. DIMM n is temp(n+1)
for TS0 and temp(n+17) for TS1. Each channel is labelled
DIMM_TS<t>_UMC<n>. With one DIMM per channel, n is the memory channel.
With two, n is channel * 2 + slot, and the addresses interleave
(0x80, 0x90, 0x81, ...). The temp index is the DIMM number, so a DIMM
keeps the same tempN when other sensors are left out of the map.

DataOut[31:21] is an 11-bit two's complement value in steps of
0.25 degC. The driver reports it to hwmon in millidegrees Celsius.

Boards differ in how many DIMMs are fitted per memory channel and in
which sensors are populated. Two optional firmware properties describe
that:

  amd,dimms-per-chan	DIMMs per channel, 1 or 2. The default is 1.
  amd,dimm-ids		Mode 1 address of each sensor to expose. Only those
                 	channels are visible. If the property is absent, all
                 	32 channels are exposed, and a read of a sensor that
                 	is not fitted returns the firmware error.

The binding and the driver reject an address without bit[7], with the
reserved bit[5], with the slot bit set when amd,dimms-per-chan is 1, with a
memory channel above 7 when amd,dimms-per-chan is 2, or listed twice. An empty
or unreadable amd,dimm-ids property is rejected as well. With one DIMM
per channel the allowed values are 0x80-0x8f and 0xc0-0xcf. With two
they are 0x80-0x87, 0x90-0x97, 0xc0-0xc7 and 0xd0-0xd7.

The mailbox transaction and the existing hwmon registration both live
in drivers/misc/amd-sbi, so the new channels are added there, on the
hwmon device the driver already publishes.

Patches:

  1. Switch sbrmi_data->lock to guard(). No functional change. The
     DIMM reads go through rmi_mailbox_xfer(), and this lets the error
     paths in that function return directly. The patch stands on its
     own.

  2. Add amd,dimms-per-chan and amd,dimm-ids to the amd,sbrmi binding, and
     mention the DIMM sensors in the title, description and example.

  3. Report the sensors from rmi-hwmon: tempX_input and tempX_label,
     visibility taken from the DIMM map, and the 0.25 degC conversion.

  4. Document the temperature attributes and the DIMM-to-temp mapping
     in Documentation/hwmon/sbrmi.rst, and point to it from the SB-RMI
     section of Documentation/misc-devices/amd-sbi.rst.

Thanks,
Akshay Gupta

Prathima Lk (4):
  misc: amd-sbi: use guard() for data->lock mutex
  dt-bindings: hwmon: add DIMM thermal sensor properties
  misc: amd-sbi: add DIMM thermal sensor support
  Documentation: hwmon: document DIMM thermal sensor channels

 .../devicetree/bindings/hwmon/amd,sbrmi.yaml  |  57 ++++-
 Documentation/hwmon/sbrmi.rst                 |  37 +++
 Documentation/misc-devices/amd-sbi.rst        |   4 +-
 drivers/misc/amd-sbi/rmi-core.c               | 148 ++++++-----
 drivers/misc/amd-sbi/rmi-core.h               |  10 +
 drivers/misc/amd-sbi/rmi-hwmon.c              | 236 ++++++++++++++++--
 6 files changed, 393 insertions(+), 99 deletions(-)

-- 
2.34.1
