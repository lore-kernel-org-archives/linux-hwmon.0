Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517587;
	b=B79oYoJ3VzFkvZN+hDHf8IuYtSIvaCirOjKWHs67HY9ZTEYMkdina4FJMFO3nLzkuQr1
	 Mnq5Jw4/dYuxDwjmiEc7qQvfM8vhf1+fOljbc5da3W1yk7P5fsPyQ6nJsj/T9r2B3tyjc
	 iX9uvUxV0h58Lx4Lb2Z0cAauZbJ+z1mQFfBk70zhDKgbciQdspRuWBxQOylWCiZqTQ34K
	 iwnhAd3Z+5ox2UaZetegUQDkbysFoOhoW/cqlT23FH/vlMDjWEweq19Ym6s8+IZZ2cuFY
	 rfGHJdCl7cPwCTAvTn6CAIu23vYW3NmksOEWcSbNcIJkYSAo0TJR8iwLLSfywpAx/EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=miJwbbC1rqLr69ycWT7bhzEBB2DiVX10YQq8wO4fzZU=;
	b=3LcIsdwajdbcbKYSWxox0tild9kDcqK5kqt6Okknr2I2ltUPjIw5KqicmBlCjG9gYuz9
	 4w9kAMU7wr1zpikxnyitCU0KCyJa7/2Fw7fSayev5Q7kvrsAG0mpnsdEYKU0xGJracvfx
	 m/C1VgdYTRYSXDOI5Gxhc4FtnBgbmaXMXc/QIWsiPFGMoZKJCKHQGl8FpCijfH2bvw0ta
	 v0+hvLucCRWmXUqqX/k+uHs+RAcSVePDEz6Tcz22xPOcPs+OmGQQqEYQcySY0ppil/ZFI
	 6Ky+mrBxr9+KdW50xjkVesP/nQqrU7cws1rH2HYASTxG3boqseq+4EYhMiUnyCP8MRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SbgW57sR;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D1B1606A33D
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 14:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D1B1606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SbgW57sR
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so553251b3a.0
        for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 06:26:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797517586; x=1798122386; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=miJwbbC1rqLr69ycWT7bhzEBB2DiVX10YQq8wO4fzZU=;
        b=SbgW57sRFYjLU0dGqEBY1EfZ9YzJadGyGDZxPLBoeD57UGY/oIg5W938rM/fxm6Dxi
         aGqQBxLTi9ORG/nbc9d/pbB8V1ODFzVbjn4FQRTD0IF0Ml3+1xi5eU7FOiVRjrxKZiaI
         ld76BrybsKoWeVnn5Z/tZ2vJbEYksZPthKzL5XNu4T/ZcR0HDrf+VirIk+LqIrjAbNLw
         7ONyZrE0o3drY+ZBE7P+w3qY+GVimWdHQefRCkTAwp5XjZd4bxJHaZc01v3lTxTzBG0h
         YWdJY9DEu+bAf7dlzmp0qNJ0UJ6hNtQxDNtg1ut9X+1bSkLyR6wlKTktzYh1I8OwDsWa
         A6PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517586; x=1798122386;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=miJwbbC1rqLr69ycWT7bhzEBB2DiVX10YQq8wO4fzZU=;
        b=Is9oCM4l2xVTNesZS7fi3enYEbjM2zFsm6dIBB6gaTm9AuZlj5tSdnzq62qo6Dmu8r
         erE9v3d5Y7PXOcr4L7MtAILZkO4/SG1i2Sw56WC+Nj44iNefnaNzHjvQIwGw4TPKy2hM
         8NaCyvlw1cHTBSIwc0OpidSJKhNXkVxvtm5meu6MgmcEIl2O6HOaBya9K7qE39DQw9V5
         qrMhPE+mCDacCd+v/X2gLx6i43mrOzrotgp5oGJc9mh0jXroE0ZPM/rxc9VVVFoR1SCC
         zBJwd1BckUCVAQyxn5qKY0IHr6AzXVAV7yi0sX6eSxSsCK0QRGQ8B0w2dcvxntbYeAK5
         +lmw==
X-Gm-Message-State: AB4q+uHEeDiHmYSX7GBJEYD0cnWqjYtNXMZVmvUqns5R/BY4880c8pGv
	thdR5OczcsG/UGaWplZ0hHzvaBCIm0/cCzmdKVGXhaBkclNvRlm/Rzc+
X-Gm-Gg: AZFdTZdVpt82AYmkJ8eb+vUGXw6ZvDPFk0EDS0D3Z+JDE1hZEZwtUDuKuns52AWPcRI
	6OsinqoQakwr4hQ9bhOgAepgoRmIk8h12dA/vnA/Hl8/mz7qX6i/glZk5/gB4IBZAJNm1eSmr9k
	p68oFQERc5mXLeKXAshd8ar7Tj55Xs3PgouLKj1eS6A/QAomdVSV5k9/7RNv0ZhJmdnz3ay1mJN
	U8V9B8W9R6n6L02ZwCTIVwE5bplJusOTPn0W3ay9Po2/vgKYpXuWlKEVrANBmBw04j3gKilZUZK
	MaMrBFrMvbBTnUs8j/xyzUM3MjJY5786yC4wCnTgIkZq30SNEIRfjj9pLHMBkTayAVTX7PKSSvE
	3tqrZTFgaZAPVTzHyyXkcSgOBFFUJsIWAICYBy4qQix+jRLut5S8dfD6zbXlJBe2a67/lmL+/bP
	C/leAlSk22GzHYJcTqLqT9UiO0W7LqRBTWQah61JqW3sj1ozN5iKD0/ubu95QaT7CFewNd8Hb9j
	heLYfYiliB5QFsnj5Av7SyKIo99wswBnCDrXE58TZe8zO8Dr4O0neEJJ1WPm5fSJZHIc5oNse69
	RysvjvVLrNcv8F9wGTs9lzHYbMWyWX7pBXPYi7HD1ApreKUSkSSw5OgMfDy8XKcOA0gPY1Jl236
	2dPQecNzLLUuzmvCY/buWoudhMHkCnO/Xeu+dA0xoHpSuugHPLEBZaZuMTlLKixJDo18U
X-Received: by 2002:a17:90b:2ecd:b0:3b4:bef:9bc7 with SMTP id 98e67ed59e1d1-3b96fe68aecmr1719677a91.7.1797517585496;
        Thu, 17 Dec 2026 06:26:25 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc2f8sm17398348a91.11.2026.12.17.06.26.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:26:24 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] hwmon: (xgene) fix teardown race in xgene_hwmon_remove()
Date: Thu, 17 Dec 2026 22:26:21 +0800
Message-Id: <20261217142621.2183503-1-shunsheng1218@gmail.com>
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

Fixes: 2ca492e22cb7 ("hwmon: (xgene) Fix crash when alarm occurs before driver probe")
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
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

