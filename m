Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269468;
	b=BGsHCKWMPEHSVSGeBu08uijMiyNFAG9GiE26U9L2U+DeH2LoZZDAugoWot6xEljwppwC
	 IkYeWT4xv7NwM6+KjZ1prg+GSD69HkFaWzqr9sXsqH/XxrwKSf8RqBm5zaVUlgH/BenID
	 Gq3NRQURGnYukSy6ck7U5A7leVR40CJ+1ia/o6EpDkcx99Pn7nMtU2ZdYKBB9X4QBfMQY
	 1dX4HRRPy2eZyPrd8sVebNUCFahRqWc/SNVZ8XONTYcOkBYqNH4WzYwujIEFrBdU0aisZ
	 CkrN+oR2sida7oUzSRISbUaF/ssSGitbtEpvHgD6enqRrstjcjmEwqwNaFn4ng6scjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269468;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=elaABJzXF58MPhHae9Cw2oKfhiwD4q7ARrZQtsGq3Ik=;
	b=lj0+hCc9p18j6Chjt05pmmGpfVlCti00mA5pSznbBLcjo4LGNvUFT0cjlOQnmCtoJinu
	 BsLxhjMblmYA+GVnmjMEliFwPngTUio1ZkJpkCV4DaADW+8NAPEYp34cSWrgX8zyWX348
	 TB70P/6q0lmooGlDe5ZKuTSv8EuYFz4o5AiX2sb+5LzlXxoXT3psw+S8dDMJdTXp65kdh
	 iBm5h4ukl396hFHtGIQDxy+DFHQpoiRZbyLYi9Dv5vWyqT0SjNz6Y5VU9PP8HweRtlAm/
	 FUwE/TEsWDabrxu2qE4LDNPGnn6jhA9uRMnzY7h8RGDGW5rQUNU+enAn4Cwte6V49DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mo9f7JuY;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29696606A322;
	Thu,  3 Dec 2026 03:44:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29696606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mo9f7JuY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=elaABJzXF58MPhHae9Cw2oKfhiwD4q7ARrZQtsGq3Ik=;
	b=mo9f7JuYP+GnIJj/Q2rsvXe34bzR8TwHBf0wLzg9/PsMJKSN/zobA/KRZ6v4DY
	X5IvUH1vUmVHa6OcP3GRXvI3qWqb6cldGeGairZ+dohpRi3t8eXL23BVcyzjqNep
	ARNs7bjKCUkIiZq/lEko50ZoMvnR4WO1KDvtH60xYkGgs=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgBXy5aI5RBrlZVBJg--.16007S2;
	Thu, 03 Dec 2026 11:44:09 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Pengpeng Hou <hppiscas@163.com>,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Peter Yin <peteryin.openbmc@gmail.com>
Subject: [PATCH v2] hwmon: (xdp710) export the OF module alias
Date: Thu,  3 Dec 2026 11:44:06 +0800
Message-ID: <20261203034406.62675-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
Content-Type: text/plain; charset="utf-8"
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
X-CM-TRANSID:QCgvCgBXy5aI5RBrlZVBJg--.16007S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Wr17ZF47Wr4UWrWxCF47CFg_yoW8Jr4fpa
	yxW3yIkFy8Ja10qa17Wayfua98K3ZxX342qr4I9wnYqF98Xry7XFWfKa4YyryDZrW5Jr47
	Zrn2qr1kWF4xAFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRyvVNUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7Ql6Q2sQ5YkvEwAA32

xdp710 exports its I2C ID table but not its OF match table. Export the
latter so the OF modalias generated for a device tree client can load
the driver.

Fixes: 35fe06d94e39 ("hwmon: (pmbus) Add support for Infineon XDP710")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
Changes since v1:
Use the author's full name.
Previous version: https://lore.kernel.org/r/20260905133800.65749-1-hppiscas@163.com

Codex assisted with patch preparation and the changelog.
Current review: Codex (Assisted-by: gpt 5).
Static review only; this revision was not built.

 drivers/hwmon/pmbus/xdp710.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hwmon/pmbus/xdp710.c b/drivers/hwmon/pmbus/xdp710.c
index 494dbe45ebc6b50450643fbf43b93c9c2640ff0a..bd062d141ae9a6ae5d87e41df05748e71f763f63 100644
--- a/drivers/hwmon/pmbus/xdp710.c
+++ b/drivers/hwmon/pmbus/xdp710.c
@@ -108,6 +108,7 @@ static const struct of_device_id xdp710_of_match[] = {
 	{ .compatible = "infineon,xdp710" },
 	{}
 };
+MODULE_DEVICE_TABLE(of, xdp710_of_match);
 
 static const struct i2c_device_id xdp710_id[] = {
 	{ .name = "xdp710" },

base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790

