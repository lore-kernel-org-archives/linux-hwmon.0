Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203451;
	b=TJaPRfG+GEf2ylS9LPVpfehKbB2wlnTuRYJQBCYTYPJir+iCyPEwC5FwAxIwMvQrdyNp
	 TWAS/3+tKtUoDH6PPSPLyBA3j7XtNAEbw0hTp31cRjjVd7HTo2ym9qqx4Seuh41njR7C2
	 jtj7NNp7PAQwFw/B1d0O2lPan9qZuiaeJf9v0BQT62Lfyh7ap9DlBDMjo9jTK1VGrtfFO
	 0QVtVCmEifbMwAXSnNwWFNLMcmifwU3+xXBCkHTglyIX/NSfgqd9kwI+XVpCRX3+gr3Pa
	 UU0hOUTJbBE+kb1wzmhepvopVmhgta3xKv+thm5yv8LI8tYaPat7Rjt4t6TX/rORGuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203451;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=dp+9C6ifwH+POzSG1ipQ+cXpdMFb93yChiEvWsbE0Po=;
	b=yo/XvF4yz/e2Taqe/SGsfijW+iMXS8FVE2MaiSZnfncnSUSGP6f45nqOHBPGRYsAskcu
	 t69mDXtOyqPDYtraLyDxBgfW1NqvQec06W1SPD7Y6WRyTb6SPx+X8RNO7rYc9zF407QQ0
	 Em1ProY/TCEb3ZYAL4AYn03uC57zkeRxzqq1JwTC8LG7KI/hAMdSjHo279UUzwn6ouDKi
	 1DCFss+j2H39wBQmApKy5o3GmNO4WD0CaDBiFXVmZ0ceZZqbtAJmEQUGEJUoMw8o/uxsG
	 iD1YkjUsnODb5w3bGn4xZoLSjSo3kILS8kg/m4Yw23nhCIwN4EKkcZ79yyAqcU+nT3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b="qpHKEL/I";
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63489606A31D
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 23:10:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63489606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=qpHKEL/I
Received: from eig-obgw-6003b.ext.cloudfilter.net ([10.0.30.175])
	by cmsmtp with ESMTPS
	id cn8Vx0JQlAR1icsiRxIlYQ; Sun, 13 Dec 2026 23:10:51 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id csiQxcZk1XduOcsiQxHdVh; Sun, 13 Dec 2026 23:10:50 +0000
X-Authority-Analysis: v=2.4 cv=Xe2JzJ55 c=1 sm=1 tr=0 ts=6b1f25fa
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=mAVIHTcV3RDuKWZrTjkA:9
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=dp+9C6ifwH+POzSG1ipQ+cXpdMFb93yChiEvWsbE0Po=; b=qpHKEL/IsEDAVyh3HRP2zvlLnL
	Lv7In2Bw6OIOo+qbbVeGrJKo8BJZM7erlCn0HcqOQH7gYSdsqaJiJcoeclbHk9GVSMLc45v+9clXC
	JnVhiGO4gdvZGXYX6ROFwx1X/M0dC7/D9I1GiyPqCkA4CpAO4C9ILYILp5S6tj17WS8YAhEf6zRQR
	bL/nJqw2MwLDDEquy6hryBbzlnD3OU6N3VcPcdy8y1FRTNhQcgoA6/seBMT7i0Pan/qyZD2sBbnec
	tqq7bMqRaGEyxn5fC948DQyXfIit0ik5sdcIgg+fPtG4O0eE3w5tj1UMwbpC9mBS7i3QMh098j50R
	sDP9txuQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:56764 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcsiQ-00000002UYX-0KAA;
	Mon, 14 Dec 2026 04:40:50 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: linux-hwmon@vger.kernel.org
Cc: arctic.it.hk@arctic.de,
	Wilken Gottwalt <wilken.gottwalt@posteo.net>,
	Jonas Malaco <jonas@protocubo.io>,
	Aleksa Savic <savicaleksa83@gmail.com>,
	Victor Chernyakin <chernyakin.victor.j@outlook.com>
Subject: [PATCH 0/4] hwmon: Serialize HID PM callbacks against probe/remove
Date: Sun, 13 Dec 2026 15:10:45 -0800
Message-ID: <20261213231049.672514-1-linux@roeck-us.net>
X-Mailer: git-send-email 2.45.2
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
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcsiQ-00000002UYX-0KAA
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:56764
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 6
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfIhaWwMq82M2WuFsSw8N1V3vd+X1QErOrt5rYso9IIyZF+SgsVA/avg4BtTYSfT46vpv6XFbgM4zdCo/u2JE/BWNSvmv/UoER1qco2dxqZ6BP7yRoooE
 VoaT4vDzp9y2PrBKbPBlKE1s/Vjy4Zlbtulh2uQaFdduitYATewO1mPRzuPvG64Yg4gdmPs6dEhUo69Yfu638wBndgcqgY5fpzaeMi0DPfWjqpI/KZfdF2l2

In drivers/hid/hid-core.c, hid_driver_resume() and
hid_driver_reset_resume() invoke HID driver PM callbacks without holding
device_lock(&hdev->dev) or hdev->driver_input_lock, while
hid_device_probe() and hid_device_remove() only lock hdev (not its parent
transport device). Consequently, a HID driver's .resume() or
.reset_resume() callback can race with:

- .probe(), since __hid_device_probe() sets hdev->driver before calling
  hdrv->probe(), and hid_hw_open() can trigger a synchronous USB runtime
  resume before probe finishes initializing driver data and locks.
- .remove() followed by devres_release_group(), for example via
  hid_bpf_reconnect() -> device_reprobe(&hdev->dev) on the unfreezable
  system_wq during system resume, or via USB runtime PM racing with
  unbind/reprobe during normal operation.
- Concurrent hwmon/debugfs accesses during USB runtime PM resume, when
  userspace is not frozen.

An audit of all HID drivers in drivers/hwmon/ found four upstream drivers
implementing PM callbacks that are vulnerable to these races:

1. arctic_fan_controller: arctic_fan_reset_resume() dereferences drvdata
   and acquires priv->in_report_lock without a NULL check or
   synchronization against probe/remove.
2. corsair-psu: corsairpsu_resume() performs blocking HID I/O without a
   NULL check, without synchronization against probe/remove, and without
   holding hwmon_lock(priv->hwmon_dev) against hwmon/debugfs readers.
3. nzxt-kraken3: kraken3_reset_resume() locks priv->buffer_lock and sends
   HID output reports without a NULL check or synchronization against
   probe/remove, while probe sets drvdata before allocating priv->buffer
   and initializing mutexes.
4. nzxt-smart2: nzxt_smart2_hid_reset_resume() locks drvdata->wq.lock and
   calls init_device() without a NULL check, without synchronization
   against probe/remove, and without holding drvdata->mutex against
   concurrent hwmon writes on drvdata->output_buffer and
   drvdata->update_interval.

Each patch adds a driver-local static mutex to serialize
hid_get/set_drvdata() and the PM callback against probe and remove,
defers publishing drvdata until required structures are initialized and
HID start/open have succeeded, clears drvdata under that lock on probe
errors (after hid_device_io_stop()) and at the start of remove(), and
adds the missing internal locking in corsair-psu and nzxt-smart2.

Note on HID core:
The underlying lack of synchronization between HID PM dispatch and
probe/remove/unregister is fundamentally a HID core issue affecting all
PM-capable HID drivers across the tree (including 17 drivers in
drivers/hid/). Per-driver locks cannot close lockless hdev->driver reads
in hid-core.c, module-unload races, or cross-driver rebind races. These
patches fix the driver-side internal locking bugs and mitigate the
drvdata use-after-free and probe-time NULL dereference windows in
drivers/hwmon/ until HID core addresses the bus-level serialization.

Testing and tooling notes:
- Compile-tested all four drivers with "make W=1" (CONFIG_PM=y) and
  verified with "scripts/checkpatch.pl --strict".
- Not runtime-tested on physical hardware; CONFIG_PM=n builds and sparse
  were not run.
- The audit, patches, and this cover letter were drafted with the
  assistance of an AI coding assistant (Gemini) and reviewed prior to
  submission.

Patch overview:

  hwmon: (arctic_fan_controller) Serialize reset_resume against probe/remove
  hwmon: (corsair-psu) Serialize resume against probe, remove, and hwmon/debugfs
  hwmon: (nzxt-kraken3) Serialize reset_resume against probe/remove
  hwmon: (nzxt-smart2) Serialize reset_resume against probe, remove, and hwmon

 drivers/hwmon/arctic_fan_controller.c | 30 ++++++++++++++++++++---
 drivers/hwmon/corsair-psu.c           | 46 ++++++++++++++++++++++++++++-------
 drivers/hwmon/nzxt-kraken3.c          | 35 +++++++++++++++++++++-----
 drivers/hwmon/nzxt-smart2.c           | 46 ++++++++++++++++++++++++++---------
 4 files changed, 128 insertions(+), 29 deletions(-)
