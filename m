Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147148;
	b=Bp4YwHP0ESgI2wS16T3gFLQtLnKZq9FUxaViCtge2K0Cc4IpCM4+Z7U9x75lSR8HNkAa
	 TVb+1WWIMRYcXrUuBegLz4Y1c5SMH1q3/syx5RvQvD89Xyl2yW+uLjqw1/v0c90F39eX+
	 BVmi5jm7axV7WVdqcTX+HxQ8g2rZkP9Ur33PMO9skvjUjGpPEfAGPJdzzpaCCA6TnOOUN
	 nJwtc54OOIpGfHvUluyn2qV65AsDa5xT6OgWRGW9ZUI7Y1GQO0063TOPUIvzb8RKUYapZ
	 WLsJJD2+cSCUECPqi/YgKkUFRCNb9CO/LDW8b4c8pdEF7GMgoyXayKL77Cor0B40Ltg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147148;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=5zbR9xNCzowA+AlDCBXYHq58B8XgaKiq+n7OG4Xo9eg=;
	b=DPGYPc6g+8FMN0xvVLfw1Z1FjH1pNCu2GNlqmBJhdEuxhHV4IA+rNmbuS6QNFq3lXcpd
	 LfYNHXI9qlinKBpo3DU/x93ORwhBvGssN+dc0hmftrMzN/PfX5wYbC9qpduXBfREXqndJ
	 Mc6JeZjAmQlwlDzc0k0uBt557bFF2hinBXZUuWPRUEROkjUi5onOPILiWVb+msYHf7UAm
	 TKNo6qDIKaRUphFpk9IQVNLmbzdhPzAr+OW+woniZ+Xht8KYL5l9gC/nzF3H7WgPSwplG
	 spA8WIq0i0RuzlWudlkm0EOGL6/DjQBqMJYQHmFRsN0FPIYQBkX0aDajW6KXRfO15/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZAdFQeWH;
	arc=none smtp.remote-ip=209.85.215.226
Received: from mail-pg1-f226.google.com (mail-pg1-f226.google.com [209.85.215.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18150606A69D
	for <linux-hwmon@vger.kernel.org>; Tue,  1 Dec 2026 17:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18150606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ZAdFQeWH
Received: by mail-pg1-f226.google.com with SMTP id 41be03b00d2f7-cd69954c755so8710801a12.3
        for <linux-hwmon@vger.kernel.org>; Tue, 01 Dec 2026 09:45:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147147; x=1796751947;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5zbR9xNCzowA+AlDCBXYHq58B8XgaKiq+n7OG4Xo9eg=;
        b=IXRcAa+qEwCsG8CA2C0YvsNtEEhmq8MQBItiSTvH2t7mvEXcxl7kBjQT+ttgUBknOv
         wBXHddbO9b7JSCDQaQHdJa3Yyh1Hr3iMy5lt9zaRHsGaS84BDidD/cJbrk+2SEs6qxwb
         UoXCac7MhrL9LEawsWYjRBswljhsGmDAqbb9F3DaaM7CxeVcLnz17SvU4SUVUuKfrFqu
         YUsfPcVGXiYB+5uCTf4G6xMsjZAaACqxJuYjodleXFCTg65mnEwotcSuc1JcPD296vbp
         Afrkvc0G3k1OYbr+W0vh0ZK5Wnvk2Ycr1jqrLyplFlfCOX+hMNy0Y2ueoTdM2+n2ZPNy
         VOnw==
X-Gm-Message-State: APuU4Z/rCwnqA6wZb2NPstYqClwK8pD/hvdkvk61MYJ4VTZrRNtavO7t
	RYAGwlqxQT41LT+C/m3rcbB2HqQ34+dkuoOVTsNolGmAEDRweyo/kdbYKcqU1FiP193di7PQfEX
	Hg4LMr/B66RXQxy2z5+gqwyvrnVMRFYq1X/cRtZNalf2CYbxvo7Dvp59vV4T6hFj6DAzBs5ajFW
	VI1Np2dcSIhHyL2L0qJmbcXXAO9V1DW9qMcDwDD/rujZtmanI5Dh4/RuC3szRzNL8qZciFPHec/
	af5B7wvvEMykTvseHjP/vg=
X-Gm-Gg: AZFdTZcoBsh3bsk7iYQfCSnaijE357cvs2Pxihpl/NtSkEx0PdsilO9+o3DsBUNN1JV
	ncV690vadqCekZN4e75hbaM2EKkAtuKd/Ftvl/mxT0OrXPEvllD4CCkrM+pSfT4IcNgb8FaRAwd
	5uDxQ/42tmxmaL9ifVbIPUIFNZDeTw4nLqT2Po+RMCuWqidsdosjLSIpaae3FlTKoAXiTQ067Pu
	Izuu94gbKQxnlJMjkVoP2BiWLOKkV0Y9fIULHG/Hv5nqaw7w/wMgXsjEnxrIWQs9YYo4hwvbRr/
	uLGvzkY97bF/AzRTtX7ONcJKByamiHr5A00fCmHcfloVBr4m5o/ENO71nH1uVzAWZ3MDcI0z+5B
	kGa2Y0xtFPT5kgOi0nuODFmlgd09SEevEWp1cXo5JhVf/5shXT2qHbJ3ToJn2Lx8v7/UJCSGZGj
	FhVVEwdEnJm1ph1GOWnICMYqUG+ybTRBM/2+TQ3U6W
X-Received: by 2002:a17:90b:5109:b0:3b1:82fb:7e03 with SMTP id 98e67ed59e1d1-3b41c9b25a2mr40819395a91.11.1796147147149;
        Tue, 01 Dec 2026 09:45:47 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b420093e30sm12202907a91.5.2026.12.01.09.45.46
        for <linux-hwmon@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:45:47 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-679f81d5d7bso20387198d50.2
        for <linux-hwmon@vger.kernel.org>; Tue, 01 Dec 2026 09:45:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796147145; x=1796751945; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5zbR9xNCzowA+AlDCBXYHq58B8XgaKiq+n7OG4Xo9eg=;
        b=ZAdFQeWHvr8BwaoMD4Ew1hkXMNRG6ZOv1Obz+S1YxeJY4cRxvO0AFV3PfZqJLWdh/7
         NXFH+t2qBRaJ2Pu8++T2pFG6sXmBk32/5a3GGLha/93XkDDya4jmAQkAVeqNsZ1iJGjd
         wMm4veBtJh2uwrDKH7rNrVvOrpksqTqnBNLEM=
X-Received: by 2002:a05:690e:4396:b0:67d:b585:87f4 with SMTP id 956f58d0204a3-67df444c4a5mr8132965d50.93.1796147145407;
        Tue, 01 Dec 2026 09:45:45 -0800 (PST)
X-Received: by 2002:a05:690e:4396:b0:67d:b585:87f4 with SMTP id 956f58d0204a3-67df444c4a5mr8132931d50.93.1796147144401;
        Tue, 01 Dec 2026 09:45:44 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a16754sm327221356d6.39.2026.12.01.09.45.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:45:43 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: linux-hwmon@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	bcm-kernel-feedback-list@broadcom.com
Subject: [PATCH v2 0/3] hwmon: ina2xx: add support for TI INA236
Date: Tue,  1 Dec 2026 09:45:29 -0800
Message-Id: <20261201174532.3114634-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

This series adds support for the TI INA236 current, voltage and power
monitor to the ina2xx hwmon driver. The INA236 is electrically
identical to the INA232 as far as this driver is concerned, so it reuses
the existing ina232 configuration.

Patch 1 fills a documentation gap for the already supported INA232,
patch 2 adds the ti,ina236 compatible to the binding and patch 3 adds
the driver support along with its documentation.

Changes in v2:
- Add patch 1 documenting the INA232 in the Kconfig help text and in
  Documentation/hwmon/ina2xx.rst
- Reuse the ina232 configuration for the INA236 instead of adding a
  separate enum value and a duplicated ina2xx_config[] entry
- List the INA236 in the Kconfig help text and in
  Documentation/hwmon/ina2xx.rst
- No changes to the dt-bindings patch

Florian Fainelli (1):
  hwmon: ina2xx: document INA232 support

Yuval Raviv (2):
  dt-bindings: hwmon: ina2xx: add ti,ina236 compatible
  hwmon: ina2xx: add support for TI INA236 power monitor

 .../devicetree/bindings/hwmon/ti,ina2xx.yaml  |  3 ++
 Documentation/hwmon/ina2xx.rst                | 28 +++++++++++++++++--
 drivers/hwmon/Kconfig                         |  3 +-
 drivers/hwmon/ina2xx.c                        |  5 ++++
 4 files changed, 35 insertions(+), 4 deletions(-)

-- 
2.34.1

