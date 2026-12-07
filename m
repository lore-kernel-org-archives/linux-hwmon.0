Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796605423;
	b=m/Y3C7opAsuss+k6DrcCYM5urRuAtzC5zn9FXWkl3vG0F1zNSeF8lYZ8/JJMQtffFzZf
	 ONA4ouYsLWTwv7PKE+Yelk0TefrU6G0U/vpmxbekGmkqUI4LCIUjAejc1RdxQ5smpo2G1
	 63zekNm2ZSaLXRpTlDR3n7lFgPBTGeCGKX4vPTMRfhrQMMydSZv/pjjBunG4mAU7DWnTx
	 38+dAdVUYVYFSKMBQGUv1ZE6w8/He9VSRsHsieRLMBG7dI6kPp5J8p2CZhbLTfT7U77GK
	 9RWbFL0Nj2aAmk7YITIbwcOZgBBzXwXCHMM31amLxG9GkWAoCYo6floAkZKnUapEGLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605423;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jLKupge9IgO8nTAzIKKIDmnqCEdihbZQvQ6VhTCcg+0=;
	b=JMzVRORcmRzDE/ErBzsNkwFs4roU7chTVXvzE1M1J3trkTlc0N87ynUHFkgQ6itzrN5g
	 c0pfEIiJhHzvSqRuK0N+WqYnVcdlzQXnkptzTTLaZHds57yrzkKLQqdiNpf0O/KDghmi9
	 emTkts/Nws1C81b168WpD8v1uTJcbc6KuG0jQq2W5afczTzbRNNysO6y/2nbaffPQ/cQp
	 Fwz3nmwSZNvONemKlFdyGOimw6gKJdIdOP0AFq8Q5CCvafpzbo5VDevh7rMrm49n1njaU
	 fYnM70BLY8l3FLAiiUu4D5uRWzp8Y7z6PefH6fKimGHTLU88MLMzpOpX0GOQa0Nj2pQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=flUPI+Mr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF68F606A32F
	for <linux-hwmon@vger.kernel.org>; Mon,  7 Dec 2026 01:03:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=flUPI+Mr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796605422;
	b=QZtygoEyuEgpfvXFsU8iaZ8A4KJ2vI/YXTNF5Hw7EiDgum9vKa7afgAczP/0LeJ59r1m
	 GQhOqnEwAhv6uNlz/6fkwzo60UowMrk3dlA9qeNmf8N/nXWI8yLCJGIG9PqIMEC/GMmIA
	 z7xaTU/garMPzXz+7XMAq+SuhOJOkwlQSk1WZ8HTdvO5ducIjOQAYVxPe1hM++N7u+WSq
	 JDbk9Q83AZYZvEIqr5CuD/eMdo9asDu1qXFQC4nLev9BLeN/hYRrwnzLM5y+SIBGbv19a
	 lPC3G22Gho4emJgfzSzeAN1tHCnbmBXGeYCzYNb9LKzC1dMOobfZNUDUMWi2mZP+7Ww==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796605422;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jLKupge9IgO8nTAzIKKIDmnqCEdihbZQvQ6VhTCcg+0=;
	b=xqrInSVxSjPdun+m9S5SUOhFFJz5oXlfU7yq5dFpuMCtU8EImUo8x9hYTM9iYEuPDTsj
	 L2VL6kXYT3BXuMwpPF5aONI1lvbswO6FCxMIMkYa94ZB6F8AwNfwlr6Ae8t+/IpBkJfRa
	 +4jkF5EW7+suNoQGflBwbfUOnSJDenvbSoTv8P+SpL5eiUl3J+0UejAv++6Vvi1LBUCLa
	 FFzbiBN+S6EFqkziN89/b8ZOvQ3mQ3Iz2URcDIpZFx8pvFyug3AOeym6vtEJoFJ0+1J73
	 PLq5owRi2Ukt7PW0aDMBk9hW2LmAu9YR7kpB9ccg7pFBko1f9BfIrNikA5Nj5MuZ+kg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 02EE91F00A12;
	Mon,  7 Dec 2026 01:03:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796605422;
	bh=jLKupge9IgO8nTAzIKKIDmnqCEdihbZQvQ6VhTCcg+0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=flUPI+Mrh+CmLca1YyxfuW1DNxFcU0XEiPA/fllDGBG2Se7HKeODp1t2g0jB2XtyI
	 KLXCKQeu8fN3ny1f8nwUvkPE6h8emMY6HhniUGp+k0SZ1F6EYa+e3bqabrG8kK+5C2
	 F9MMHDLtosl/Y75cnsU0DNDhOa1ke7JVJe4YN4KwHGQR9Hve+lw1ij407K1aI3dzYt
	 rrIgOSgih/iKTVwGtY0ChA9L6U3UtL/1FlV/NazZ/mXTXedM3mBXyufpW6VmDTo0pb
	 fVONo67/9kKiwzKTD2eZkbuZdT47oo33y9bsTuS42/NkEk93kAX+PnnwjIEOZjAs1Y
	 bToFsbHAm8uwA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 84CFB50A02;
	Mon,  7 Dec 2026 01:03:41 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Sun, 06 Dec 2026 19:03:42 -0600
Subject: [PATCH] hwmon: (aspeed-g6-pwm-tach) Clamp duty cycle before
 scaling by clk_rate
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
Message-Id: <20261206-kbug-l1991-v1-1-ead3dca0b25b@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAO0FFmsC/yXMQQ5AMBBA0avIrDXRCU3qKmJBjRoEaRGJ9O6K5
 Vv8f4Mnx+ShTG5wdLLndYmQaQJmaBZLgrtowAyVxEyJqT2smKXWUpiiwAZVp3SOEIPNUc/XN6v
 q3/5oRzL7e4AQHlLixn5uAAAA
X-Change-ID: 20261206-kbug-l1991-c552a26d6942
To: Guenter Roeck <linux@roeck-us.net>
Cc: Joel Stanley <joel@jms.id.au>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Ryan Chen <ryan_chen@aspeedtech.com>, 
 Billy Tsai <billy_tsai@aspeedtech.com>, linux-hwmon@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796605421; l=1891;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=8W3ht/WAOXE2BwiEvcM0NJq1rr7c3CzD37Dt3Qql1LE=;
 b=OM9Scf4pUfMpDyBWc/37b4zqJc+rOTJCOasaccWRdzw9Gz5ujpGK4JJ5YeNIwaMeE0scW6jUh
 OTuGZRi7jQJCawYYerVk5kDvpnrQpeYSPjMhdnj6wArvb4PG6QDoSP6
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

aspeed_pwm_apply() limits the period to ULLONG_MAX / clk_rate so that
the multiplication by clk_rate cannot overflow, but multiplies the
unclamped duty cycle by clk_rate. For a very long period and duty cycle
the product wraps and a wrong duty point is programmed instead of 100%.

Clamp the duty cycle to the limited period before the multiplication.

Found by a static analysis tool.

Fixes: 7e1449cd15d1 ("hwmon: (aspeed-g6-pwm-tacho): Support for ASPEED g6 PWM/Fan tach")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/hwmon/aspeed-g6-pwm-tach.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/hwmon/aspeed-g6-pwm-tach.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hwmon/aspeed-g6-pwm-tach.c b/drivers/hwmon/aspeed-g6-pwm-tach.c
index f07c9a036b69..0d3e10b34a80 100644
--- a/drivers/hwmon/aspeed-g6-pwm-tach.c
+++ b/drivers/hwmon/aspeed-g6-pwm-tach.c
@@ -220,7 +220,7 @@ static int aspeed_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 	dev_dbg(pwmchip_parent(chip), "clk source: %ld div_h %lld, div_l : %lld\n",
 		priv->clk_rate, div_h, div_l);
 	/* duty_pt = duty_cycle * (PERIOD + 1) / period */
-	duty_pt = div64_u64(state->duty_cycle * priv->clk_rate,
+	duty_pt = div64_u64(min(state->duty_cycle, expect_period) * priv->clk_rate,
 			    (u64)NSEC_PER_SEC * (div_l + 1) << div_h);
 	dev_dbg(pwmchip_parent(chip), "duty_cycle = %lld, duty_pt = %d\n",
 		state->duty_cycle, duty_pt);

---
base-commit: ba86a5f96928105041c094242c449a3a92c5ee40
change-id: 20261206-kbug-l1991-c552a26d6942

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


