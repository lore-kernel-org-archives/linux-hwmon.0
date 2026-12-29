Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798539966;
	b=3BUpz1QMuC7o1U0/3dK4ByQDyjE/k2+GstyquedIYOMyQV1vHhAnlsi+vHOWkqyohasb
	 HwbxVTrdO2Drx5palSxmyd1ALGBzy6GhejBq6PQzgqpYmYxufNzO4EPiNWeyApCffYFPa
	 GDCJnhWyMdGLsIi2T3xFBK1CkFccdrOJa8UF4Wk1RVtg8/fqO+b1t2VbQDqy+xzyyNchs
	 cPmdyUT7Nl/IXzJebJ7g/8+lI2F9IbNMHNPXuH0ZqInhaLo9AYR4YSoE5/uStFYksarmU
	 W7FCfg8DHzSvXFGWi3Ja1soCkZZObYRYRFOW+hjJzoiouOCf9k3Qm1Yglw0dTTSFUNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Pb4bLbCMpvH2rpLd2eEsViQw7I7P7Mj+RIvG2+KpKxo=;
	b=d9aRjRvJduRWehw3iLKGPauSAqE3AxJvvpgKXjLJ/1VxOWgN1IV+75iAxt/l4a8DBp83
	 CbfH1ZvFayJSm5t9DGUAe+cRUeMCBMf9qTA4NtsJlFO+KAxXVEQjFEf8nz4K/et5EHXFy
	 ASUrt2IwsVH1+N7j5xbk8iNBOHHrQSQrE6mfsHz1aVcybPbEU1FihstlS+lWZ6LjupmL8
	 +PHSTA9RFiXFbaCR2H+P6a7bS4CkuuL0RfvdJIwXxw5smXXuiBILxm1N+Pl7ohWq6+AG/
	 xj+uzUtzH6461pc9gl7bX/j6x1BYGMRncAGyMzS/kd5eEmrWifYhvDw/JzlwSGDSvzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=crvQAEmK;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85252606A330
	for <linux-hwmon@vger.kernel.org>; Tue, 29 Dec 2026 10:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85252606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=crvQAEmK
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f7470ce351so56900125ad.1
        for <linux-hwmon@vger.kernel.org>; Tue, 29 Dec 2026 02:26:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798539965; x=1799144765; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pb4bLbCMpvH2rpLd2eEsViQw7I7P7Mj+RIvG2+KpKxo=;
        b=crvQAEmKiY2aKF5iRHR/fiE0Q92gKKLW1syF0B7ulQEa3t1fOwrqOzqVO9Y8Kqi9P/
         0hNxAslIzLGwUELgWqKMCo8gWEZYnmdFwHjZYXqfUnSle67t8MMoKmv5EvtgV1w/Ia/b
         DXEFpWAWJOAiU5cFvmgxDcphBJYJrMfXqDRv/2OnHgBN/F9OciJ9Idis2ANICtuxZxaX
         5OEZnhPgetDWdSRQ/gRv9fg3UFdIHWyp/zvDVwfyCsk4q2Gfnni3b3FGKZU65k9e+eyS
         M9UNGY5ZAcrdnf1akvUgxEJmquU4jhKnRW+QGABSCpabaldXWiHRml4+BzoeLY6vjJNQ
         ve7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798539965; x=1799144765;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pb4bLbCMpvH2rpLd2eEsViQw7I7P7Mj+RIvG2+KpKxo=;
        b=egJebp41MSzzxAH8f/6f42fb8XQvke+HFT3SqIyqKlPlOhjP1zLqhTMhwRT6FEIugv
         q69zhvChUwyUWUiC8/XAUOvZW/Y8I6Q9M3TUrk+ppqyIYsB0v164HZ/dJEbaaEM+2mDi
         HFV2V01muubXWBJzH6Fci0KxqbpcYgFFlSGjah4oADMWGnn+2M9fB9ApTxlJAeqk4wML
         LGnZEGKv0m1mPLQZkXnp4TBv4vc0CiigQ6KfX+YBLV5rCuqFDzhEBBhYzLC81t+0QO0s
         GcL+z+LTR37NlfnGA8AO10BTLxEyBHAIb+0DP0hRe1kAAuU+8q/TvwbH7wrkaPsXje73
         RZ5A==
X-Gm-Message-State: AB4q+uHOTsigslwlPynxcrWL+WWDI50rlLe0j/rm8lOdpuYLkRLC6Roe
	LduVV5hbYYuK2Gmsy8ebC2EkUkTSgwIg7GioDo6P8JBTIwZMPlNzhADK
X-Gm-Gg: AZFdTZcYElS/TTCDvhPGhXAl8csGLC7hHSqF4Owzo3Aqrd/WBNZuRjsqjW3esBcNpRD
	pO0ChUpmFiP8RRdQOpJLeubTqcMTf3rIbEKUdVxmnfREyXwY8BXAssph59gcFbgTxLD2AUvlCg5
	kgxdCD8FE3XEVYKoSzFCDQPKlYFjosEoFWzn9RssgRdb40p81KvtQPJO+So9MoFU+32KBNa1Bbb
	ebGYk63rfk+HghynBiTSYyOWcS+erc601hakGivQzP0EPPHbQdkxwcYuM5zuUZsxUpUnFJ2SLpY
	8TEhjEcdnneQPJ4Fc7bqnNU3QWDLaAagl7+88WWSQXhDJYy5R89BdY9SSkpd7T9UeHjaTCZlcnx
	TZ8+HDGeVMkfFUt7PN4mkUdQmGmWXowGJnkyPZUtwySdqsJk5IyXkPOkoawEmCyCOYdQtN3yabZ
	kTcxi0+Vmmb3crxUaeUGF3dobqKNFTLkEu0QUDl/claKXd1PGguWsICkrpHGUTBnTpOi7hhqG1Q
	snzT7xztUwko+m4m4nX3KeFWIeYo6ROueOMcfVzrNGMeG0QMzM82fj2SW5nnQMEKOZL6l7h/jKc
	iuVYMUqbMA7wKwxp7MfvNoCFOcvfrXQG4771/lCnDM+kg3xIFPLrKozj7w==
X-Received: by 2002:a17:902:f686:b0:2f7:2a74:5f65 with SMTP id d9443c01a7336-2f77233aff6mr186559835ad.22.1798539964713;
        Tue, 29 Dec 2026 02:26:04 -0800 (PST)
Received: from EthicsLabMao.localdomain ([140.116.223.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f79964a40dsm124368935ad.47.2026.12.29.02.26.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 02:26:04 -0800 (PST)
From: Mao-Chun Chen <c6h12o6james@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	Mao-Chun Chen <c6h12o6james@gmail.com>
Subject: [RFC PATCH] hwmon: (pwm-fan) Rewrite the PWM if it does not match the cooling state
Date: Tue, 29 Dec 2026 18:25:50 +0800
Message-ID: <20261229102550.113291-1-c6h12o6james@gmail.com>
X-Mailer: git-send-email 2.43.0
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

pwm_fan_set_cur_state() returns early when the requested cooling state
is equal to ctx->pwm_fan_state. ctx->pwm_fan_state is also updated when
pwm1 is written: pwm_fan_update_state() maps the written value to the
highest cooling level that is not above it. A pwm1 value that is not one
of the cooling levels therefore leaves a state whose cooling level is not
the PWM output.

If the thermal framework then requests that same state, nothing is
written, and the fan keeps the pwm1 value until the thermal framework
requests a different state.

Example with cooling-levels = <0 75 125 175 250> (Raspberry Pi 5):

  echo disabled > /sys/class/thermal/thermal_zone0/mode
  echo 30 > /sys/class/hwmon/hwmonN/pwm1      # state 0, PWM output 30
  echo enabled > /sys/class/thermal/thermal_zone0/mode
  echo 0 > /sys/class/thermal/cooling_deviceM/cur_state
  cat /sys/class/hwmon/hwmonN/pwm1             # still 30

The same happens when user space takes the fan over for a while and then
hands it back to the thermal zone: at 45-50 degrees C the fan kept PWM 30
for about 7 minutes, until the temperature crossed the next trip point.

Skip the write only if the state is unchanged and the PWM output is still
the cooling level of that state.

Fixes: b6bddec01932 ("hwmon: (pwm-fan) Add support for using PWM FAN as a cooling device")
Signed-off-by: Mao-Chun Chen <c6h12o6james@gmail.com>
---

Notes:
    RFC: is changing the PWM through pwm1 while a thermal zone also controls
    the fan a supported use? If it is not, a note in
    Documentation/hwmon/pwm-fan.rst might be the better change. A similar
    hwmon/thermal state mismatch was fixed for emc2305 in commit
    364ffd2537c4 ("hwmon: (emc2305) fix pwm never being able to set lower").
    
    When only the thermal framework writes the PWM, the output is always the
    cooling level of the current state, so the early return still happens as
    before.
    
    Testing: Raspberry Pi 5, kernel 6.18.50+rpt-rpi-2712, step_wise governor.
    The driver was built out of tree from raspberrypi/linux rpi-6.18.y with
    this change; pwm_fan_set_cur_state() is the same there as in mainline.
     - Reproducer above: unchanged driver PWM 30 after the write of state 0,
       patched driver PWM 0.
     - Normal operation with the patched driver under stress-ng: state 1 at
       50 C, state 2 at 60 C, back to 1 below 55 C and to 0 below 45 C, the
       same as the unchanged driver.
    Not tested: a mainline kernel, states 3 and 4, other boards.
    
    Tool use: the problem was found and analysed while debugging a user-space
    fan hand-over script with an AI assistant (Claude, Anthropic). The
    assistant also wrote the change and drafted this changelog; I reviewed
    both and ran the tests above on the hardware.

 drivers/hwmon/pwm-fan.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/hwmon/pwm-fan.c b/drivers/hwmon/pwm-fan.c
index f21150a56..ea7e6d817 100644
--- a/drivers/hwmon/pwm-fan.c
+++ b/drivers/hwmon/pwm-fan.c
@@ -420,7 +420,12 @@ pwm_fan_set_cur_state(struct thermal_cooling_device *cdev, unsigned long state)
 	if (!ctx || (state > ctx->pwm_fan_max_state))
 		return -EINVAL;
 
-	if (state == ctx->pwm_fan_state)
+	/*
+	 * A write to pwm1 can leave a PWM output that is not the cooling level
+	 * of the current state, so check the output as well.
+	 */
+	if (state == ctx->pwm_fan_state &&
+	    ctx->pwm_value == ctx->pwm_fan_cooling_levels[state])
 		return 0;
 
 	ret = set_pwm(ctx, ctx->pwm_fan_cooling_levels[state]);
-- 
2.43.0

