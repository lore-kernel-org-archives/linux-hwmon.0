Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.32.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184583;
	b=P8NMZXbJBgxLISt85pz1BbQpJjXwclCP0tsuN0PHmx2i1CMtBJ0u8uxYzpDotF/FvowW
	 uvER01JmejaLtTXPp9bp6BagC/hhS7AXGRaTPTjXlDS6Sy75u0zXlcK4WeAczSmVhm4Fp
	 JsiRNH5BbvpIjLPiaJAHjSaG4EkvFvFGaaXrFTYj85Q51iljDIPkov3wNMj6hGnYZlKBW
	 kD+lzFDmNzuEwqokJsEoXDy6U3iyX6GLAHc6r1cmmHwRFfX+0d6SaNHCfSpON+Gwepjle
	 W5nN0WEcD9xH7PHEq/JhWYudfgdFde0Qu9M4I0j4EPgvz4sjQ6qWxcSQ2HlodBocQBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184583;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=v58sHnj9IqldPku/wFcWrIax1/8qTlsday5cGP+G0bw=;
	b=V2xVvPAvFC69x1ADLNNUMd/s3j3AtHil8aJaGuyk+/FIShDSHZ/gWb1/WqrHk7CHtAfG
	 diXhvR63R8os5fxA3ApFIvxtwM/sClwNNWWhV3aA+t+Dp2gOV9c8vx/mggneCjpMizo1o
	 ++1bDrvv3pS09zqhfsYMNjGI+SxcVBiBO5YGl4eUpp/W0CWYJAhFbWfppqDzx4fkFfL9F
	 BnK9ixO55ffYEovYe/2D0wxADMywJ6LvDKqhCjMOasWUoJDmb2pt5tYRd7UmAURc+oG7B
	 TZ21MImh6TTnHBi97+TqojaT+75DJoD3r01WsC1EUfywVh+UGJ19nYj5o/PMjCsCUPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yeah.net;
	spf=pass smtp.mailfrom=yeah.net;
	dkim=pass header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=nPbxGYg1;
	arc=none smtp.remote-ip=220.197.32.19
Received: from mail-m16.yeah.net (mail-m16.yeah.net [220.197.32.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27038606A31A;
	Fri, 25 Dec 2026 07:42:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27038606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yeah.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yeah.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=nPbxGYg1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yeah.net;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=v5
	8sHnj9IqldPku/wFcWrIax1/8qTlsday5cGP+G0bw=; b=nPbxGYg11+SifE2mdD
	lwsndk8GA0g8lh7D68kZxFiXcfVYC9iPOXAUJrkSh2rw6JZNElIJ+4jhnE9MnCs+
	OEgntIBveAKmO73qwrkIZpXVtHQhrOrTJT0KzVG+MZOylfm9VzIdViglK/Lp2FUq
	ZHyY1akmmo0TASJ2jTgXWY7YQ=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with UTF8SMTPA id Mc8vCgAXHy0uHi5rDqhwCQ--.50222S2;
	Fri, 25 Dec 2026 15:41:35 +0800 (CST)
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
Subject: [PATCH v5 0/3] hwmon: Fix mpq8785 issue and add support for MPS mpq8746
Date: Fri, 25 Dec 2026 15:41:31 +0800
Message-Id: <20261225074131.1915454-1-wenswang@yeah.net>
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
X-CM-TRANSID:Mc8vCgAXHy0uHi5rDqhwCQ--.50222S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Jry7Xr45XrWkXrWkXFW5KFg_yoWfAwcEkF
	4xJry7J3WUZ3W5Wasrta1xX3yjyFWFg3s7GF1Iyrs7Ar1fXr13Xrn5AwnxX3W5Ja4ayw15
	XFZ5u3s5CanFgjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xR_UUUUUUUUU==
X-CM-SenderInfo: 5zhq24xdqjq5hhdkh0dhw/1tbiIhD5nmsuHjBUDgAA3k

From: Wensheng Wang <wenswang@yeah.net>

Add mpq8746 driver in hwmon and add dt-bindings for it.
Fix mpq8785 telemetry and fault limit issue.

v4 -> v5:
	  Add mpq8746 to Kconfig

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
 drivers/hwmon/pmbus/Kconfig                   |   2 +-
 drivers/hwmon/pmbus/mpq8785.c                 | 107 +++++++++++++++++-
 4 files changed, 110 insertions(+), 6 deletions(-)

-- 
2.25.1

