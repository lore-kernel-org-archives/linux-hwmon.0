Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287646;
	b=aNY4Ys9Y55Z84KMhJtWiWt1RfCe+8EypvZB6PL1LMWLFngT4imEdR1DaRWvCsjxelOAW
	 LnaqQRWjENlpRKNmGQGh0Ug22VxyzD0gcgkqtsXIa+oPyjlJjAgHo/HHGtyoFvrulSfI5
	 aaDQOqJqgDAx0CGlsmiQdxxIE1IoyxBIGe1Bo2Z/T/VrnlGXswgcCqQdnh5I7/pDpFH/N
	 GeIKVCuGbQUM0yjWJAEnxf80BXD1C+yIHYUx8R/FFcAmo+NccDu/3t9mvh+DlVN8oxCl5
	 9BV9CMn+VQY0A/E0z182g4PnHKbyMWP1ytO+uvubsIxfnzvTz8sFbJInv0tiAFvTT1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=usF5ubaNS2XVS1O/Mca03dwlLUHIniHKYcrJ0L0yF0I=;
	b=FOJ7j5vrY1KY9t6T5tLTS9y6QBw/dNidiE4vyaEou9aWT1Qa4lBlu7lQevghqXp3/yFr
	 QRX2s9Sx/EK7TmvHYg9dLJkGkGCo0fkYfvphLJo33ppEZotkVdVYR0tVyNnbdgoCvo7LW
	 oWGmXTCmUfLdTWxBAgA7j+LFgL9Zh8WtRjvf0x/FjXRp2jr2h8yEHlV9kaPdTbgeDW2D7
	 UQbwLKT/AgYF6eeJ3+ndN9EkzblO7fJ6H8x+Q2M7SdZQ3CByE9F4eDttijKY4i+w5Nupc
	 Mgi0/fSQPUlrYogjf40uWk4W+not28f4ZCjd9Nc9H5rCPMdz5F02g0LsiG3eTRTLTaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UpNWa6Jc;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D7D4606A32C
	for <linux-hwmon@vger.kernel.org>; Thu,  3 Dec 2026 08:47:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D7D4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UpNWa6Jc
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b5489c6b26so2930610a91.2
        for <linux-hwmon@vger.kernel.org>; Thu, 03 Dec 2026 00:47:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796287645; x=1796892445; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=usF5ubaNS2XVS1O/Mca03dwlLUHIniHKYcrJ0L0yF0I=;
        b=UpNWa6Jc6KzjPvLOGJsEIN97x3unEJ7mwYX189zsqpcM7nCLRRLKQt+i91ajY0wNxc
         wchGysHEI49y8E4vNGWL7HeKwmHyWKXrSppPp4Zty3w1t1izD04Om+Wkd4OwJe4XxW40
         9qlLNdkiTbMJUz9P5nYkkpflSFUli75kfFqqJ2Df1Nsm2ZVX/ABUrv6y0ckbYplO2xUK
         F4z9JSBERXtAsLl4dtQw09mUR0vXQDUbFzaqASLVyKSNsmvIGxB0zf6NkjHDGiaBlIKj
         aEcL+GgWQpRfmr1L/KpC/a8h9OS62oaETJWf1OOWMCMbxrYtelaAU5f8EDJnuhMK1//d
         kiIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287645; x=1796892445;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=usF5ubaNS2XVS1O/Mca03dwlLUHIniHKYcrJ0L0yF0I=;
        b=fs8YFkhN8WvsL2QNsB3Fo2FbBChJJ1P7xxVa2CLUD9WU2PCBwkFhyzYpM/1zNFSL0c
         2CVJGZTo5hlp4gLF7ycuqTFmmOb+vUfTODAMpfMsvE4aaYLNS/vW1z46p/Y8FKlULj36
         rwmcnY4FFvrtrDyqOQML9+WlfglvY4p/fpSOE3IShWKMiLOpXjt7dU7RL92jywM9vE3p
         GAnYRKGsXFP55mEyhGhat+ryd8Fups8F1eIKr6Sd91rC5ORqxRJh9yeEnx19p24qY/E2
         odFe1n7g9Z1kgSqCLEX6E6+1EYJGhu19BkSAUBhQ4PCtSP7J0RJqD4f0aBmBdR0FmpqM
         GSkA==
X-Forwarded-Encrypted: i=1; AL+hErH+20S+GT1WXAVNve8vzz0odCwLFEF4pUEmCDZFk1WHWosxuPGBjmc3Tz3WdaTB8k9OB27EMdp6VzzOiA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9bjEkmIsx3lwEWbChpkDvFnY1aloxbj2NkUBzSV9uNTVzW4eXG
	fPE4qIZAN41AHzMedgAYCWIXZ74rw9y7Wfq/OFU+GVxU0CWNnfs5cGK1
X-Gm-Gg: AZFdTZcrqz27BI9RUyXq6voMa3ofcfK+qMkCMEGzjS6iyBiDrFFgZXxMXn8XcpOUbSv
	HcwfzWmsrkUfpcAaEQ19tkY+99s7LCebxPh13B+tuozn9MxFFuOGuaNhLEd/walE3OUFix3n9lb
	4eqGBib/GfP4TCMIkU8j6D6Sd7fhbNKFDZ8v8bcob09vgVOviLYYTvPw81kTTWTgCJVTfA2SByT
	wuR59K8qWuqjOkbRkpKmdlp9cowTmPCBf74Lpk2Yq1xe0MPxbvwLWG1ivHpYrLWw/JEkIF+fMBA
	+690LAPXfmtrMnzEMcoq2PKED7j2SDhUoxNw6Rwfa5cNiWJ2j0NwumA5iC9XIEcFOm30IPaglel
	UJylenPFoGN2canDg46fXhtIs3PpRKJNXw9x+1NbvwiFq/7aJxtw2RXuZlc5VHq25v2s6YrV8Um
	7b+J74IIm8xMKV3k5Z4XhqYtIChqL+FvLLDNd7v3TWycXA1SFdfij2J05CsyQ3df70DEZRc97ST
	RqcHHpvM5rO9YjC62i66EuOq+1MmFBzsmdzJhjKmN6iK+5xsjygEu92Xu2IQTUApinfaTAhS8OX
	FPTk3cS1PjI9g2o3YHRBL3GR94zjTSs/EMKrJOen2nBC3VlwmYZ/EKtt5vUgr5oIMvnwrQAvRZ8
	kPlVI4FHmgj2zsAwW0BzlPmJ8qsf3dhBa
X-Received: by 2002:a17:90b:5109:b0:3ac:9176:e837 with SMTP id 98e67ed59e1d1-3b41c956568mr43067738a91.50.1796287644709;
        Thu, 03 Dec 2026 00:47:24 -0800 (PST)
Received: from cs00-MS-7C09.. (2001-b400-e350-ead7-f2f8-9ae3-fb38-7c5e.emome-ip6.hinet.net. [2001:b400:e350:ead7:f2f8:9ae3:fb38:7c5e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d486efsm3237475a91.9.2026.12.03.00.47.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:47:24 -0800 (PST)
From: hsyemail2@gmail.com
X-Google-Original-From: syhuang3@nuvoton.com
To: Conor Dooley <conor+dt@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>
Cc: devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sheng-Yuan Huang <syhuang3@nuvoton.com>
Subject: [PATCH v1 0/2] hwmon: (tmp401) Add support for Nuvoton NCT7719W
Date: Thu,  3 Dec 2026 16:46:33 +0800
Message-ID: <20261203084635.5694-1-syhuang3@nuvoton.com>
X-Mailer: git-send-email 2.43.0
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

From: Sheng-Yuan Huang <syhuang3@nuvoton.com>

Add support for the Nuvoton NCT7719W, a temperature sensor with one
local and two remote channels.

The first patch updates the Device Tree binding. The second adds
driver support and updates the hwmon documentation.

Sheng-Yuan Huang (2):
  dt-bindings: hwmon: tmp401: Add Nuvoton NCT7719W
  hwmon: (tmp401) Add support for Nuvoton NCT7719W

 .../devicetree/bindings/hwmon/ti,tmp401.yaml  |  27 ++-
 Documentation/hwmon/tmp401.rst                |  14 ++
 drivers/hwmon/tmp401.c                        | 213 ++++++++++++++++--
 3 files changed, 227 insertions(+), 27 deletions(-)

-- 
2.43.0

