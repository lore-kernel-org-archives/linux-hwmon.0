Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578596;
	b=dqVaKoyJTLBCwQTA6MisY0WUC5V+xyFOXcC/UA9hp3oY76glg+jiczDGfbX/Joy9Dmd6
	 m0ntkfVfCvh8uhC+8b5N4BP+HgT5SvMTceKa3lzAZ/m5SxsrrC/kbIWHsbwEpXhJ/6cWu
	 XEoMhV1yKPxbV4w9mXi1AMz1nL5dsnsCQPIB4QRUSZGrjKmk0kDZWe7STC+ogHM5Xl5S1
	 XAuHe1x0u5JWKIf/Zsyi+vL7KZqIjWtjzzUWrpRjysuOlHGoZLhUZeuep6PIjuEN3nCWF
	 U0ZUdCUcXUjgmOiVPvgK6lBlZ6JpvGWm17y3lorDaDH09JP2G60FwCwAlyR49kOt4ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AuvvspFJmhJUucr8Y+s6O8BBNlQFgliGGujrukWWzqo=;
	b=oSkVObUFxMn1li5ekAThvMYq7XWxjpwzSxux+okvX5TjkA3fn2Ui0CPHzhuns7eyzgPD
	 0tBsbuUGHaXx1dH9JPQVesJxUwgbL3YqXypfc9Dft6Y3bzuTlq6svW3xxaZPskW5lXezs
	 yDlSxOHzAQRwxN8Tj32vOwzxsJJyxQFKChCyQIdNTImD7ttc15DYWi5crkH5o4pb4f97M
	 aO+sCcUaVUi+cUcMnL0B30fNiHEmuqQh8UPNdjzbB9LQpxt74g5kkYZtmR1f7ZGUS+v+Q
	 e813aTlIshfaj5Nk5VTrv1mDRv0A8Ihu7PgHyYaCpeAcEaSbBx9JShtiZMAHR//BwTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZThOijuy;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC3B606A32D
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 07:23:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CC3B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZThOijuy
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so1163520b3a.1
        for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 23:23:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797578595; x=1798183395; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AuvvspFJmhJUucr8Y+s6O8BBNlQFgliGGujrukWWzqo=;
        b=ZThOijuyABKYNRYimzMAW6aIbwZJYyOwZsBExRmNr8WevSvqOt8P8Pg5Z1T4n9P/MD
         B1oXC2kZUaEAO5OImgcl9rc4HYz6m81owSMylUWYT3ZggAZ6XyaC9dMJdJzVCP+uwr3h
         7PaGxze/BU0bdyEVixJO3fPiYEv/TcdYiaPLZ1WOG51/xsrjYQWkfUypfV7cuOd0mN4v
         +cI8zSvXNZ3YzVTULR83Vef+D4k0YY48gka+hIS4JQEQtD1CQ/4zXvmb2p8Tl7WTfDKh
         QmgsP7sMG2cClTiiGttpkzlfkKEblcVMVVPfILpVDRmzW5UmOv+S5OqW6XN2fdKkiNV+
         nquQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578595; x=1798183395;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AuvvspFJmhJUucr8Y+s6O8BBNlQFgliGGujrukWWzqo=;
        b=J7HkgTaphaYDcUNAuQiiou5UrLHsniUXsAkEwh+DOPalCzhn5dLcLQipeE7uo5Pk2f
         Pz+EEq0vWp2UH6ThA+Wm5yxR5Jt3kF878uK7Yfd8PHhYpFhfAwzFHFZfB/rDuZg7Ioq8
         RZD3wbya2tVxRuOyApfUAlHnOlyTz0qc7uztpBa/ps8lgSBw4b8M2pnnFCQJX5pykJK1
         sriRufpRtAINx7EA9eeItuc9nbgpJ4C0xYqzUWQ0kW194iEKNj89e2a+z2iOoMmCG8tF
         ahEitC0bNBEdMkLj+NN5oHncOSuafxKD2SuwS82XTahbGdrIMgI3ILnXAdytPcA2A2CY
         9BcA==
X-Gm-Message-State: AB4q+uEnrsvLbJY+nU8erePCSJGNup1FplwtYfLgT2ddR8hnkNdmagjS
	PK2hZs6GU8CwfMqkBoNLZD1Qv/tzdtI0Sun5yobCFNQfu5lkWoOB/2o+
X-Gm-Gg: AZFdTZfR9fZoA10nSaWs7S0UDLb/ruYcr77XLpS+wmWigby647rGOeWNN1L65hnFWXY
	PzlECD58lwRKydVAr3qy31J8aTt1r4kJ+Tu9ATxEopHovLPNv0TUy7YmOwP35xBjnFVlWuFELMJ
	9gRb/leTApBw7GUKW6mYDXbrKH+nunA6Cm6DKfIxZFbJKo8b7V4s5obJGYKSXSp/00JNTvXaN3H
	L8V6AMQDUcfl6CC9yxPk9mvLreu+YZs+Jst44Cl1UZO4noJ0VGNfxuWnbzxGDxHvyoodBc83DMJ
	cIXG+w1jIG4+EwjYZrk+F6FHtCpbs5B9Ce1D8zTW2T9f0+g4IpQR8EDZWq8BKe1jZlDovhKKWjR
	8n4SLBhndwGslG5VA4y70c+iuOu3efvQRXT+w1wGi90o3aDTe77yEIVF8VHnB7xlD9JlbvteVTX
	QPbBHm84GI9sDvEYSDzSIwI1SVH0l62CqydzsudONUscIPqiA1NNgzBdILpMkWu2dhwVDjSBUi/
	39WUnN18kYPmohXAKk799swAyOuDf6HWH1JO12FUDjKO38SkwvEqQgP8xaVq57a5l6DZQCqJPbi
	sGtmRj8LMMXwwm4hNppm5ZKwAEoW2cq3rVZQV9XYTK8Dq6KAupB7YfwxblMBLWm+bJkn33tI1rs
	hGIIufpLUgIZd0ZWFLxPgF1MU0rylsvRhzrVaVBX4hMSAwD2p4pa0CRQfndaTl+aWN3DGtP9/I4
	goBl4HCvevHBvMrA==
X-Received: by 2002:a05:6a00:4147:b0:8f2:3809:58c2 with SMTP id d2e1a72fcca58-8f23809593dmr427412b3a.37.1797578595360;
        Thu, 17 Dec 2026 23:23:15 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef797055f3sm10096699b3a.16.2026.12.17.23.23.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:23:14 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] hwmon: (xgene) fix teardown race in xgene_hwmon_remove()
Date: Fri, 18 Dec 2026 15:23:11 +0800
Message-Id: <20261218072311.3168254-1-shunsheng1218@gmail.com>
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

Commit cb090e64cf25 ("hwmon: (xgene) Fix use after free bug in
xgene_hwmon_remove due to race condition") added cancel_work_sync() to
xgene_hwmon_remove(), but async_msg_fifo is still freed before the
mailbox channel. An RX callback (xgene_hwmon_rx_cb() or
xgene_hwmon_pcc_rx_cb()) firing before mbox_free_channel() or
pcc_mbox_free_channel() can push into the freed FIFO and queue
ctx->workq again right before devres frees ctx.

Moving cancel_work_sync() after freeing the channel is not enough on its
own, since in ACPI PCC mode xgene_hwmon_evt_work() reads
ctx->pcc_chan->shmem, which pcc_mbox_free_channel() unmaps.

Unregister the hwmon device first, use disable_work_sync() to drain
ctx->workq and block further queueing while the channel and PCC shared
memory are still valid, then free the mailbox channel, and free
async_msg_fifo last.

Fixes: ed42cfa881e1 ("hwmon: Add xgene hwmon driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
v2:
- Update the Fixes tag to the original driver commit (ed42cfa881e1),
  as requested by Guenter Roeck.
- No code changes.

Tested in QEMU with KASAN using a virtual SLIMpro mailbox; the ACPI PCC
path was checked by code inspection only, as I don't have X-Gene
hardware. Used AI assistance while auditing the teardown path.

 drivers/hwmon/xgene-hwmon.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/xgene-hwmon.c b/drivers/hwmon/xgene-hwmon.c
index 0823882189aa5..fe8629163fa3b 100644
--- a/drivers/hwmon/xgene-hwmon.c
+++ b/drivers/hwmon/xgene-hwmon.c
@@ -720,13 +720,13 @@ static void xgene_hwmon_remove(struct platform_device *pdev)
 {
 	struct xgene_hwmon_dev *ctx = platform_get_drvdata(pdev);
 
-	cancel_work_sync(&ctx->workq);
 	hwmon_device_unregister(ctx->hwmon_dev);
-	kfifo_free(&ctx->async_msg_fifo);
+	disable_work_sync(&ctx->workq);
 	if (acpi_disabled)
 		mbox_free_channel(ctx->mbox_chan);
 	else
 		pcc_mbox_free_channel(ctx->pcc_chan);
+	kfifo_free(&ctx->async_msg_fifo);
 }
 
 static const struct of_device_id xgene_hwmon_of_match[] = {
-- 
2.34.1

