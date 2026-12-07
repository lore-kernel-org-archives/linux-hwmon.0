Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.32.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632905;
	b=uGpZuLCB+aTJw7CnCazx4OGMry9D1bJDE9kvqY4kkWHKoyORxjXKVcRulb4+VtWZO3P0
	 HYL3jKvIEyV7kicO27eqTU8IH1JwApEp8lmkfgOyq5i8Z+Q2/O6lQ0AqTAGCJOj9T2qbP
	 ZUNJdYxNhkGR+HPNJbURD8eLdKwFVqh8/mU+NitGo6F1oBSHiI9mcqcE6RQ+39dVE1WTk
	 apN4ox5LdwndAEs3Eo/DSbs0o6HhC0+JgWQ6kRs0yL4EOqEwdUVYwtkI/M08CfTvnplhK
	 /jHub1dyJKqx9p9JhDAfoYfZBHBpkV7qo1g6IY+IrwD1B3eFB8UXDtRSfqMgQMzRaCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632905;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=yA5ZwzwdeKkC4WeAX8cZvBDiSrl87HZHTcK+CACRB9c=;
	b=Pp4ub8h91nsvNShXumVe3i8Ax4b7XH6UcI5/0Ejow4y1cGzIiB/2e/WKEB6yVD3HcXcI
	 idUaUQTNxW6XUrb4UxEag1dP2ve/Vu9gyabI0DTx216yOrRnQkrPq3cAlHlunIfSEaOi1
	 56BSzMmILc26IJbPgjr3B/STfNI9A3fbXM7N8bxw3wZ6QUqyoNRgODDwDXFeucL4Vw8u6
	 ARf9X8AOHpVVd8iJ3k6pAV0UJDN8OW3Pk03if5ws9gkNlS7NM2R1T6TruC2zBfE3K8+nN
	 jdyG9a3V4DyKgZo7vl0HKk6PECX5DvtsTRLGechcUp1Abha5fIrnBhETdRMFfVCvjgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yeah.net;
	spf=pass smtp.mailfrom=yeah.net;
	dkim=pass header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=fYHor+mg;
	arc=none smtp.remote-ip=220.197.32.17
Received: from mail-m16.yeah.net (mail-m16.yeah.net [220.197.32.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09F07606A68A;
	Mon,  7 Dec 2026 08:41:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09F07606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yeah.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yeah.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yeah.net header.i=@yeah.net header.a=rsa-sha256 header.s=s110527 header.b=fYHor+mg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yeah.net;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=yA
	5ZwzwdeKkC4WeAX8cZvBDiSrl87HZHTcK+CACRB9c=; b=fYHor+mgy2UbUGzzwz
	QNhnSoM1/fLNrr514huWXJHtHSlt9KBDOKz5kjoYFP+T+6oRVYBy+/juvCogHNda
	fyMORU18ZxWPuwGFE7nj7r6RLgoaIaoSrLZ3sRba4q7qXBRBX3QVVu+1wUKz0clI
	FSpm1DVNQyZncqLsM2zhX5EZs=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with UTF8SMTPA id M88vCgD335r9cBZrmG+jBQ--.36730S2;
	Mon, 07 Dec 2026 16:40:30 +0800 (CST)
From: wenswang@yeah.net
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux@roeck-us.net,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org
Cc: devicetree@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wensheng Wang <wenswang@yeah.net>
Subject: [PATCH 0/2] hwmon: Add support for MPS mpq8746
Date: Mon,  7 Dec 2026 16:40:12 +0800
Message-Id: <20261207084012.1430605-1-wenswang@yeah.net>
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
X-CM-TRANSID:M88vCgD335r9cBZrmG+jBQ--.36730S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrJr15tr1rXw1kZFW5Cr4kZwb_yoWxXFgEkr
	srWa9rJr17X3WrWFWDCrn5X34UtF4rKF97GFnIyrZ8Zr43XwnIgFykXw17J3W7GrW29Fn8
	ZrZ7Xw4fAF17KjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xR_UUUUUUUUU==
X-CM-SenderInfo: 5zhq24xdqjq5hhdkh0dhw/1tbiOB+7YGsWcP8bPAAA3p

From: Wensheng Wang <wenswang@yeah.net>

Add mpq8746 driver in hwmon and add dt-bindings for it.

Wensheng Wang (2):
  dt-bindings: hwmon: Add MPS mpq8746
  hwmon: add MPQ8746 driver

 .../devicetree/bindings/trivial-devices.yaml  |   2 +
 Documentation/hwmon/index.rst                 |   1 +
 Documentation/hwmon/mpq8746.rst               |  73 ++++++
 MAINTAINERS                                   |   7 +
 drivers/hwmon/pmbus/Kconfig                   |   9 +
 drivers/hwmon/pmbus/Makefile                  |   1 +
 drivers/hwmon/pmbus/mpq8746.c                 | 247 ++++++++++++++++++
 7 files changed, 340 insertions(+)
 create mode 100644 Documentation/hwmon/mpq8746.rst
 create mode 100644 drivers/hwmon/pmbus/mpq8746.c

-- 
2.25.1

