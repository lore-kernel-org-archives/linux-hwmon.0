Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=1.95.21.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787380;
	b=smK10qh/3lgf6o3lbvUi2ZQmrlPjZq8vd0Pnp2zX1BwVp3+/U5yet4SsTogEzg21HpQK
	 rEjA9dhDKdGdcY60X9+S1IuH+2vtTxkN0peUk7JGdOPRs7dHmaebmebbiK9Da177aOqO+
	 lo1WU0BG7uF2dw2vN1UXJeg5hpEl3tbQUBvuSyGe1DuMyl2WGFY2rpODz+JbzoeINO7gZ
	 RfUcYNY1/YKI6eXrLsJKL6O8SdaifZkS2RCOGy4tqLn8XJVODzKCNub2Rzyck2cRj2Pq7
	 OmjjPCNlBEWepVYI6RiaSnYOzIp9JmCDRt8x/t7N8N2vaajG+6sCVe6jgSE4IEmeDBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787380;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=1MnkNEEWIFK1xuvJBbP/R5lKoCeijdVNZ8zaYow0qlg=;
	b=fZpNUO+DGTisw1wF9EV4nXA4Xi3ORIZA7RlnU4UWPgTKahHWeWuVbzmah9CcE3nNN+AL
	 WVzFaIfFniSnlJyRZmULa7vRqbMPPxVbn18X9JtoYs+Gl5T/ajfWyHEhrtbS13J+RV+O9
	 WrvqWBkte2BdHbo3YLKnmpCXcDLK9OwhNxBwgbRtjBozhaOs5awRoSY09Q34+MsABhbpV
	 RXbEuR2sfxxxxOVsMyumvtnk969Blr+Hy6x1VQe4LHqcTNa2XDoWn+kxbXPkj0Cfjcmdd
	 DokdXL2Y2ZzwdP0EStC6x7j4wvqFBRsMtq2p1RLWm8rgz1CUsjTsTKsm0i3IOIVRmPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yeah.net;
	spf=pass smtp.mailfrom=yeah.net;
	dkim=pass header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=KNwv0vZr;
	arc=none smtp.remote-ip=1.95.21.17
Received: from mail-m16.yeah.net (mail-m16.yeah.net [1.95.21.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D77606A31D;
	Wed,  9 Dec 2026 03:36:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96D77606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yeah.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yeah.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=KNwv0vZr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yeah.net;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=1M
	nkNEEWIFK1xuvJBbP/R5lKoCeijdVNZ8zaYow0qlg=; b=KNwv0vZrCxynAnktRb
	5NIzNFtUqSHyYP6eKR5MTahcdaApy1WcQnyo/m/z2wARhdqRLpL/irhsifJvwBIL
	JsoIrc3m+xtmt0LuOkEhgOiS1COczP5UAgSqa0OkhYsYtdF6pp+78WV/o+FijCl2
	GopeBXHFojXn44f8QilMihmYE=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with UTF8SMTPA id Mc8vCgCnby98zBhrKnd1CA--.24875S2;
	Wed, 09 Dec 2026 11:35:25 +0800 (CST)
From: wenswang@yeah.net
To: linux@roeck-us.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	vjardin@free.fr,
	carl.lee@amd.com,
	ythsu0511@gmail.com
Cc: linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org,
	Wensheng Wang <wenswang@yeah.net>
Subject: [PATCH v2 0/2] hwmon: Add support for MPS mpq8746
Date: Wed,  9 Dec 2026 11:35:21 +0800
Message-Id: <20261209033521.1481417-1-wenswang@yeah.net>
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
X-CM-TRANSID:Mc8vCgCnby98zBhrKnd1CA--.24875S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvj4RJUUUUUUUU
X-CM-SenderInfo: 5zhq24xdqjq5hhdkh0dhw/1tbiNx0z12sYzH1QHAAA3A

From: Wensheng Wang <wenswang@yeah.net>

Add mpq8746 driver in hwmon and add dt-bindings for it.

v1 -> v2:
	add support for mpq8746 in mpq8785.c

Wensheng Wang (2):
  dt-bindings: hwmon: Add MPS mpq8746
  hwmon: (pmbus/mpq8785) Add support for MPQ8746

 .../bindings/hwmon/pmbus/mps,mpq8785.yaml     |  1 +
 drivers/hwmon/pmbus/mpq8785.c                 | 85 ++++++++++++++++++-
 2 files changed, 85 insertions(+), 1 deletion(-)

-- 
2.25.1

