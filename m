Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539697;
	b=E4UWgXdBmNlIfF4mw7z4QaWzuhopU7BxlVBdtwe2TU7DFPJ8ocIVVSND8//Rmlf3hGV2
	 O+PCBXod8lWAcbdoJXYp8CWZNWkVdip+ah/36RJg6X5FrTdZTn5mey10xZM9rDqhUXqHD
	 nvN2+srpb/Tjl611YlhjEHZE7A465/dCe4IXzyFi/Kt25ZEyclR7+HnmjC1w0p9zJx+1+
	 SdR3GYW7nc5q0uv8Hy5cJekT91GN210TMUf0WRHMsVzBmYoKJTggL3mUQw++9/AQxZ1kA
	 /P+WFdEw+PRQYhIwIZTw3h4R1tR1bKOQ5ol981dkF8q4nnoMGkg6igDX73/j6YEEQiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2Zi/AlQ3z4mEh3pdE0OtTBsalcds3wHCXa4sxH6+8wc=;
	b=msNCjkCkHxENcpTTR59WW+TINqse1phXGtAcy9lsQXXY7YqjuwpS+wn5+mkZtvWr8+Y7
	 6L4UdpsjIfhBV0FDETsKjXgG7AXC5QM5HM06t0xTtk8hfnF10tm5favW1YIwO+MHZ5u63
	 PTB3wQNpMEQLeZJM8ZoEIoloZUEC879mpk68Sw31J3oicVCwN0r7+Zl6d27SEtqXD3L81
	 TnMu4Tp40/+uh0vEA+2mu8fjuZFbM2A5wOmnMIkg2Z6akUx5exRPDMIKf9tNhLQbWKFjA
	 2Z6HLt6uq2aAtD8LNF0D7vJIT33VF8+ePeh/j4VO7AMTOEAAwUOf4NeXs4VT67BsFQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FWd/LToH";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E10A606A31D
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 20:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E10A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FWd/LToH
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so12262265e9.1
        for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 12:34:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797539695; x=1798144495; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Zi/AlQ3z4mEh3pdE0OtTBsalcds3wHCXa4sxH6+8wc=;
        b=FWd/LToHDpGYM/PDj6ZvbpL56cqbkdgfCDIJzyz77J+v8SnbH2ybAHLuLLm9m7ZU/J
         a7Bpjuf2Zvk+jfybkP4ZqdrWoZ14qISqbeNK23d1DudHE6j4nlLAk2iCqRKWpb2Jy7WL
         dKozU+FXIVCAbF87fqntqUd5VNObagG92ZY3c54u3T8rrMeWx/fFu0eLaxyOsnoYVUYq
         hhixe2MLMumBewPKdFQLAO3xzXNKskdKDiwP2OCQHpeFPOfZKIe+86E8ZktRZTMFDnrf
         dikHdHmbWiKp9qDXcfCQI9/uQTfImTBGDhkaVsCjNWWXD5HoKZO7IbTpEYjBwMzFomke
         q8Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797539695; x=1798144495;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Zi/AlQ3z4mEh3pdE0OtTBsalcds3wHCXa4sxH6+8wc=;
        b=Y+8Slq2rEVfeopJyEzWzs/xJqnmyRoJUtE56WtYhpgRMBeHSV6SvEnLmvWrYsaFs9R
         JqY7nDkIfon9q6NctrR3kjUh+koMxqTuqFKYQpdk9FWIafj+tkwy4ctNJfp/0TVgOXTP
         w607W8H7yxaqnABi7vjrdOufaR4xti197HTXCM7MrbPA8bLDQxHWOONgzjcbKaeoGVJw
         ZbzgInUVsluu6A1EcXA6SKrIUwkfj1yKisZIwf1j9bvqq8yPihXxPvbj6Az40wDoTTnk
         Fee6wtz4QMMXQVE4pfDHZ2Dp8bHQpE3UU5NWDV871yMTMrAKFMer757sHG4NLOicmHEK
         BZqA==
X-Gm-Message-State: AB4q+uH0+JGDSYTkURHFKjzJcF6zQSubLV6LGFDy6dKa7oM3Whbn9GCD
	oG89wSDraalVDUQkZXu6jbk6S1XtQeA/Fzh2F3BDyFQd3YQkm6qoKpOEHrG5w0BTfaE=
X-Gm-Gg: AZFdTZdMKmJyc0ln4w+PrfOm6cNCLYg0Wc1TXhdHRr3H3oa+XijbxfwME0Wrn/K6M+W
	9NCr8jgqMt0tB1AZjXIn8FDXqozrLbeXbeP2DM3dQRaqTXSSBnP7IxTVtoXNPxbht+8hwzS3j+k
	bAD3ObytZ1fVsg4/oJsdRyjIU2KFIhR6UMkb/0nXyJRX72QhmSMmbZ5GoWxnF2K6QlEBHIL2nc1
	5dtbgZ3ERixqZw7KxeCWEUwpSeqhNIYIxxY2iYY+BtXoThoa5nN2U0PUKTolyPRpqTy3aKKijLa
	BxoPc+QxQT9ywwwclkmfmAW6nh6xCHHkF5UJYWrQBJ+nfb+Km/5NNcHfOlAJ5oulOdJiu6bdpPE
	kHUzbl5YsivXQ83/jscL5KH1m+RtUJUIb0Pi68LRGB17tY0b/+CVMdG2sYB9i6F0aqvA4TtYZpf
	pgyr72EHSHv/9S9D7fOE7j4G/3n/j/0coq37nbNvN58JihwE8QPhBA3Ms41CWnuko3IPyIurh/b
	vlG68L5kUXJjJ2GfPTWqXmhEQ2ucd4qMIVysUVzgqZyMZUlbofZpRjRSBTfYerz4U1QGm/6LHG4
	1DyfKnMoHlUhLhcoawClMaqtTlpF67Y1fw90tJ1HngA7uahMWc5tzCwb3eTWV3LCAF/jsC3Z6Pw
	4t5CbuPOACW4cC2czkAploMhevqoNHIY=
X-Received: by 2002:a05:600c:3b8b:b0:4bd:a0a3:4dab with SMTP id 5b1f17b1804b1-4bda0a34f72mr48897055e9.29.1797539695138;
        Thu, 17 Dec 2026 12:34:55 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6c73sm15888989f8f.53.2026.12.17.12.34.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:34:54 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org
Subject: with_info conversions of small I2C drivers, tested on i2c-stub only?
Date: Thu, 17 Dec 2026 20:34:53 +0000
Message-ID: <20261217203453.210424-1-killallthehumans@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Hi Guenter,

Before I send anything: after the nct6683 series I'd like to convert a
few of the small I2C drivers that still use
hwmon_device_register_with_groups(), starting with lm73.

I don't have the chips, so the testing would be in QEMU with i2c-stub.
I load the driver before and after the patch and compare all attribute
names, permissions and values, plus the results of writing a set of
values (including negative, LONG_MAX, ULONG_MAX and overflow) to every
writable attribute. Any difference goes in the commit message. For
lm73 the only one is update_interval moving from kstrtoul() to the
core's kstrtol(), so values above LONG_MAX return -ERANGE.

Would you take conversions tested like that, or would you rather only
have them from people with the hardware? And if they're fine, how many
would you want at a time? If you would prefer the real hardware tests, 
is there a process for me to submit the i2c-stub tested patches with 
a tag showing they need real hardware testing before merging?

Thanks,
Darren
