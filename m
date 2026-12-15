Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=1.95.21.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304321;
	b=MnkAn8no0PhOivU9088pmiravBjA60UcJKjDsjhja2rLGjogQlWABFEXsXpfcn8HwErV
	 rAm1X0jFbpT+6lmEftfRu02E0Qc78/3LgeIpkRafO6W74VvRseGu25LK7I9vEa0/U/WPn
	 JMfYM+OLzQKepI+PKEDYb10MSHrCGi2fyDmSE0fTz6xWP53vR6O6mi+SxDjOY9XhUFRH0
	 Bag1PNBgqmB+pvlLx/I68CpLUgQSL4p68GotSzdKpnBX08hcL0/KF3hNqG00UVbIrrYm4
	 z/Lm7/ZeWLhWe6AoLPj+7bJfAgcDifYXG/MbXRhdt7WyBVXpHvHfXyNNxOkZCa0daFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304321;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=jLxSWDMVCO1DfofFuXGa6fdWipQaPgnxAPGGYR7v4RA=;
	b=tMK4N6bJD3i1VhWk7Vl/Z53YE8NYiNuyPkfuOQhRzR4E+P5h73J3IhA4om4K7pYgm10Q
	 nIXuENG4GPULqLG9HgSDST5UriNAtyrmjVxA0y/CUx3j7b0eb5Lv7IK4gxtLELjS5tSMJ
	 WwwPaCLwjmKZ9xvV5UrKDNJsUAD5n7/uheorc1yJ/+6Mi5G1M6z/6L6jicH/P7JBPbRED
	 qgLZY4FV4p/qyaiQVFWB6xUYEl8ctaKFnQfAdYypMyzqGpvxPjL5Qvb5C9Gi5cDEQbvH5
	 WIML7dtUCyYBEYvOSxct1wwS5xFCtoQbOOLLiIN6n1juNLX4c2fnOE8MHXKSDUQ0LVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yeah.net;
	spf=pass smtp.mailfrom=yeah.net;
	dkim=pass header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=MgCVmsuf;
	arc=none smtp.remote-ip=1.95.21.17
Received: from mail-m16.yeah.net (mail-m16.yeah.net [1.95.21.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D24A0606A31D;
	Tue, 15 Dec 2026 03:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D24A0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yeah.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yeah.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=MgCVmsuf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yeah.net;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=jL
	xSWDMVCO1DfofFuXGa6fdWipQaPgnxAPGGYR7v4RA=; b=MgCVmsufkpYXCFTLEr
	lRunX81hK/HpRIkqps27TEgZdyelkrMPoN5fwVGt8IjfpSdi2RQjSYO7NgyRNU5U
	BqJC4ZJ869O8gpGZvMPgQxMlsMYS+Xiz7gHWPjPqAAtDIS64oZ7v7Xc3lRcdUWpu
	sItJbsCcve+YD3m0zLz45RGDQ=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with UTF8SMTPA id Mc8vCgCnrizDryBrWMrRCA--.41980S2;
	Tue, 15 Dec 2026 11:11:00 +0800 (CST)
From: wenswang@yeah.net
To: linux@roeck-us.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	vjardin@free.fr,
	u.kleine-koenig@baylibre.com,
	carl.lee@amd.com,
	ythsu0511@gmail.com
Cc: linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org,
	Wensheng Wang <wenswang@yeah.net>
Subject: [PATCH v3 0/3] hwmon: Fix mpq8785 issue and add support for MPS mpq8746
Date: Tue, 15 Dec 2026 11:10:56 +0800
Message-Id: <20261215031056.1532069-1-wenswang@yeah.net>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:Mc8vCgCnrizDryBrWMrRCA--.41980S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvj4RJUUUUUUUU
X-CM-SenderInfo: 5zhq24xdqjq5hhdkh0dhw/1tbiNgQApGsgr8QUdgAA3U

From: Wensheng Wang <wenswang@yeah.net>

Add mpq8746 driver in hwmon and add dt-bindings for it.
Fix mpq8785 telemetry and fault limit issue.

v2 -> v3:
	Fix mpq8785 telemetry and fault limit issue

v1 -> v2:
	add support for mpq8746 in mpq8785.c

Wensheng Wang (3):
  dt-bindings: hwmon: Add MPS mpq8746
  hwmon: (pmbus/mpq8785) Fix MPQ8785 telemetry and fault limit issue
  hwmon: (pmbus/mpq8785) Add support for MPQ8746

 .../bindings/hwmon/pmbus/mps,mpq8785.yaml     |   1 +
 drivers/hwmon/pmbus/mpq8785.c                 | 106 +++++++++++++++++-
 2 files changed, 106 insertions(+), 1 deletion(-)

-- 
2.25.1

