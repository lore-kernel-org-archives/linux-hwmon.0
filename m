Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797660280;
	b=vwAJ7V+Bt7cyKCuip1+0tIEzZBWUOqSP2CfCLyc5reLeS3ZPyQBI9CKJFJJTnt4SRibt
	 Xqs4ai8riW1eb6FJbW3prsocobjt6NdXlZz1Vsmg8I5r6slI5wbChGorGiE+66deYIC/H
	 3i6PH4oJrhG5T4ItP/WxT1p5aN2coIRFyFm+gaylQiUsnlgmY6jvkpCOI4pyEP9ZQ9+I7
	 32YsGKmv+jJcuOOhlcsGVaSZILh1/xLWQ94AMMOHAazzAgzP/4eQz8xKQXGR6HIpqosgA
	 VAuf0LI5Z3wv7ZeklZVMcSmlNMKZBLVCOdmZ6CGV/Vm6vK/Ede35lv1565bfGzRQHmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660280;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tWy6Bxf+sUvFLjw7n6ucrKfKKvH93BVMy7WQLuxl980=;
	b=qKUugfh5X1E1j831TPw5li2bGb3kMcV/c5ObL9oMTw1T535E/YDP00hukoVbYKqvcNcq
	 /+d9O/tHFc09A/pUOMISvDooec2J/+3tMGArnQ+6agcLTJB3SvktVWUJadQmI1kZJl5lc
	 ffXt/z+2x8ZIQozSErQ0rM8UeiOQNFCDT154PlM45/C4KOEb2HeInXjo//5XJ6zO74XyM
	 rwL9pzydH+23mM4durcdZ3gu5zkPTOilBjpQ3w+P4+Eni5uPdoulKmw6uT4qhU28qOf95
	 FGMqWfY3r4BP6Y4i1oXKK3fA8XWf7YQf+8M5NU3UBpvp/NIZJG0xacHNEzcXvIfUVkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNLcchfJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE2EF606A32D;
	Sat, 19 Dec 2026 06:04:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNLcchfJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797660279;
	b=MK9d6eQS88qR8AsP9l2qeBTBFT5HzT8cdWh9xhEj5a8vmj/36Owo0deBMDSmgPw9x4kX
	 78rBF6HvEaxJj/SlYNLS7CnewWw3JzPUsJN/74YcUuzSZBgQmDhF6bIqlaZxAdRUN7le2
	 ORTJ0t2Mqh50omeAjt5sfqemcjqscZuohMRoYB01tB+no7xfBnqwfpG7iYl+FDf/iu/eK
	 0wdMmNwwxqKhF/B5RER6AlLXX7t2Fm07lA5rmySSzezSn1Iq2FKuTa/1WLTwZuIKt6Ubn
	 9Nu6W9bofI4OUxi4BKwoErAGTXxJM3gEYFq7Ya/0zgqq3XaAa1Qmlf83Fp8ESHo3vfg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797660279;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tWy6Bxf+sUvFLjw7n6ucrKfKKvH93BVMy7WQLuxl980=;
	b=JOjQcFKga9uAQIfIuRt1fu2i9B7NLmjU8jbbiDxZFgp15G3yCtNFRJCyIJ1KI1Gmrxx8
	 bkqpK+Kp2iD1Nb17if083tq5Y8bo5d7C9Wl2q2lUfkxUzVTJQicdmgD3261Aq9RUxldb1
	 VcrrggbfsvPvASZr9+p9FZ52KCkCbzRWQ3k5Xy5EmHG7y63MW0poljjdRh+fUFK8dliWL
	 fHLZ4Supxo6dz3nVt+Hpmo6I3hP/qxQ30bNETlRTBsap7Hs1EfF7TGBi5tdfB7v52Xz0/
	 IW0sWd9whBIXgqGU9tWl6+aEGAblXzkB5T0lYZnqSbFkkLABqKhyEWQjJz9uowmPdEw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 202861F000D9;
	Sat, 19 Dec 2026 06:04:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797660279;
	bh=tWy6Bxf+sUvFLjw7n6ucrKfKKvH93BVMy7WQLuxl980=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=QNLcchfJDG8ney0BGtzS9T6RYZaGAlNjfy2fMYc4qC4IyR1Dc+bprrqKamt3qEBDQ
	 aaSQFDScs9nr3Ykrdt6P2Ep085fW4aUfLtiEUE3SF7fgjBmgIDj3E4XYdl8sM79vcy
	 UoHHBHKXo/JCPROqn/0Esb6uxxMvjq7AVpW0NvPxJA34IX6zeti8QICP/9x/bs1gJu
	 e7yVcE9E250au8//eUsftQq3t59pM2LkRwaMyHJkxZlmQtJQD1tH2SZPnJeO6YT3zf
	 fnCLovpZyXVy1y9Zvs+CFeuADJSdG4Az9hF9svk8Ld4QPWK9yUd67dr+GBfZi7CLqo
	 CQ1rrNFb9/v3g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 751E5556F6;
	Sat, 19 Dec 2026 06:04:38 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay <devnull+azkali.limited.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 13:04:37 +0700
Subject: [PATCH] hwmon: (pwm-fan) Turn the fan supply off on forced power
 off
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-pwm-fan-suspend-supply-v1-1-2ac258296dd5@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMwQrCMAwA0F8JOS/QVhisvyIe1jbVitbQWHWM/
 ftQj+/yVlRuhRU9rNj4VbQ8KnqwA2C8zPXMVBJ6QGfcaJ2dSN53ynMl7SpcE2kXuS00xZyNSSH
 E8YADoDTO5fOLj6e/tYcrx+d3w23bAfRXQoh6AAAA
X-Change-ID: 20261219-pwm-fan-suspend-supply-9cff00dbbc63
To: Guenter Roeck <linux@roeck-us.net>
Cc: Johannes Kirchmair <johannes.kirchmair@skidata.com>, 
 linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797660277; l=1101;
 i=azkali.limited@gmail.com; s=20261218; h=from:subject:message-id;
 bh=J+/0mmT+1VxD3Y9e5j0whKeLfa1pbV/i8GKOz2x2e4g=;
 b=gjdRBuTbiMym+W2m8kFDUfMWu8l3+wWBotFDSIkzH3aBSg2z3VLDabpjO4KluxMvxhDJ+Fumg
 0qTnDJdnGkwCb/nUee9BgyezhDnx3GNHHP/SNAX5Omt27UXCwR3WDH7
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=76CMjtryjo7+vXWLhDyPiyjTZndpMKhUlX2ATuW10t4=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20261218 with
 auth_id=1925
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
Reply-To: azkali.limited@gmail.com
Content-Transfer-Encoding: 7bit

From: Alexandre Hamamdjian <azkali.limited@gmail.com>

A forced power off disables the PWM but leaves the regulator enabled.
Across suspend the fan then stays powered with no PWM. On boards where
a low PWM line means full speed, like the NVIDIA SHIELD Portable, it
runs flat out until resume.

Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
 drivers/hwmon/pwm-fan.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/pwm-fan.c b/drivers/hwmon/pwm-fan.c
index f21150a56625..13bb9b51521d 100644
--- a/drivers/hwmon/pwm-fan.c
+++ b/drivers/hwmon/pwm-fan.c
@@ -184,8 +184,10 @@ static int pwm_fan_power_off(struct pwm_fan_ctx *ctx, bool force_disable)
 				    state,
 				    &enable_regulator);
 
-	if (force_disable)
+	if (force_disable) {
 		state->enabled = false;
+		enable_regulator = false;
+	}
 	state->duty_cycle = 0;
 	ret = pwm_apply_might_sleep(ctx->pwm, state);
 	if (ret) {

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261219-pwm-fan-suspend-supply-9cff00dbbc63

Best regards,
--  
Alexandre Hamamdjian <azkali.limited@gmail.com>


