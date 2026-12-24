Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.32.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798082814;
	b=BrlNNsqKLAwaTIv3OdPRbYp2TAbu36XL/elNbPycsthxJtoInE0bom7VZX+vSMkjr3tl
	 /Y4trtdDrz7PB67gz8KbmDQkL5ldW87i+HQjhDj5Li3WNpUwDZ9Aeiqw4HD1Y9adRrtSe
	 FD7HO9DYNwaPyNGUNkPw97LPdqjk/4dl+ia3DcD2gFMMisuxfVsKY0mIQs8f5rY/QIrt8
	 aHSRTgYC6OscC1hW1xP6hl1o+m7egfBqxUYz2xjywH/3S9nJg+FutIowCRU0VSm5vB3Sn
	 M7qbzegjhyBjizIkuDN2CsMkrCKvvC4LwWVabFvtGdmdytV3iM34CNCSFVyDyEN2nLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082814;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=v4z81A0VRhIjiHvKJfDSqJlP2SHBAhJHgecsU+CvACE=;
	b=LMXpsSOPTsxq/4aEGg631eI2xYhODNZ/jhJZCAAwTf9Pnnm5pJG2BTdj90fQ5ebxHCNc
	 mBBTSDz+4Zjd8U57TrcXOnMHxnRAcUzpXxMHqVj1ZEEq250088TONu/r82y//6dYOAQIg
	 4KtSxkDQYVGKrqH0EjCMZB+KfNoDZWV6GJzi4xTOzcmt/ZVUKlq0arS+vn8uaLFMfK9DK
	 1j6lCOz2ByKAVJ5eC1IxAm1LaPTEiS2eGunTBZEw4xljtv29n5khGCae73EkwSuk4qxei
	 X0Vj85Exz0vD9yYUIzrZsYCQVZO9BdCwMn9+wTr/Iy1uTYpTPlP7Wpod4o45CP5Ny3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yeah.net;
	spf=pass smtp.mailfrom=yeah.net;
	dkim=pass header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=Wt2NXubG;
	arc=none smtp.remote-ip=220.197.32.17
Received: from mail-m16.yeah.net (mail-m16.yeah.net [220.197.32.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EED93606A31A;
	Thu, 24 Dec 2026 03:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EED93606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yeah.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yeah.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=Wt2NXubG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yeah.net;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=v4
	z81A0VRhIjiHvKJfDSqJlP2SHBAhJHgecsU+CvACE=; b=Wt2NXubGZ74uDnMxsG
	JgDNMfTGmcLame87wHcsQjldu6Bk9tyvsRv6URVI8S+h0ojofBV6SplBKAY1vdlW
	baBStBXwR3iIAWm+5LhewSmKfPqBsFGaBzF2SkENM482xpLg2mChKydNAOlfvLtE
	tlyDHDWLGo7sbz0hubAJIrnoQ=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with UTF8SMTPA id Ms8vCgDnX3e6kCxrPHM1Bw--.20173S2;
	Thu, 24 Dec 2026 11:25:47 +0800 (CST)
From: wenswang@yeah.net
To: linux@roeck-us.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	ythsu0511@gmail.com
Cc: linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Wensheng Wang <wenswang@yeah.net>
Subject: [PATCH v4 0/3] hwmon: Fix mpq8785 issue and add support for MPS mpq8746
Date: Thu, 24 Dec 2026 11:25:42 +0800
Message-Id: <20261224032542.1906112-1-wenswang@yeah.net>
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
X-CM-TRANSID:Ms8vCgDnX3e6kCxrPHM1Bw--.20173S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Jry7Xr45XrWkWr1xJFyfCrg_yoW3KrgE9F
	4xJry7Ja4jv3W5Zas3ta1xJ3yYyFW8K3s7G3WIyrs7Ar1fXr45Grn5AwnxW3W5AFW3tw15
	XFZ5u3s5C3ZFgjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xR_UUUUUUUUU==
X-CM-SenderInfo: 5zhq24xdqjq5hhdkh0dhw/1tbiIBs43GsskLsI1AAA3v

From: Wensheng Wang <wenswang@yeah.net>

Add mpq8746 driver in hwmon and add dt-bindings for it.
Fix mpq8785 telemetry and fault limit issue.

v3 -> v4:
	  1. Add mps,mpq8746 to allOf block in mps,mpq8785.yaml
    2. Remove useless sysfs in mpq8785.rst
    3. Fix data overflow issue when writing a negtive limit value
    4. Add mpq8746 to mpq8785.rst

v2 -> v3:
	  Fix mpq8785 telemetry and fault limit issue

v1 -> v2:
	  Add support for mpq8746 in mpq8785.c

Wensheng Wang (3):
  dt-bindings: hwmon: Add MPS mpq8746
  hwmon: (pmbus/mpq8785) Fix MPQ8785 telemetry and fault limit issue
  hwmon: (pmbus/mpq8785) Add support for MPQ8746

 .../bindings/hwmon/pmbus/mps,mpq8785.yaml     |   2 +
 Documentation/hwmon/mpq8785.rst               |   5 +-
 drivers/hwmon/pmbus/mpq8785.c                 | 107 +++++++++++++++++-
 3 files changed, 109 insertions(+), 5 deletions(-)

-- 
2.25.1

