Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969264;
	b=gI21zEfw1Fj+OEgQrxlY9HTfLHWsjeipGZTVOIAMR0K54cmHIwlm4H4Mu3DXSUK1tqEb
	 vIJmR3wizfhFwPi+e3PKtqn+7I/0KwIL5JdK/WcgHmuDA6jT1BEArNggiwlNRQvYNPjST
	 aNR9r0ScIIxBd1IM0Fs8w5HwAat0fOJ6BRfefv7/Cb/Joz+VMpxcIcWYWqzhQmKeGwYwi
	 PpxZce0/5s7LDtxm9KruQNjJUId1Sq2JhboLC+DxhAYPz5rsb8lGFNEb86c1xqFA08w0f
	 m48/0rdOv1qOFfbr5WJiNQkptK+sxPG0Hbz1wf02QipGq8o5Pk1+wBqAZ/L6n3yxb2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vfARv3cmXGtbdK03LR9W42abbTLM5pNnwa3TKXQgdOc=;
	b=fqKTSz089doDwhM2MG4hEeIyvFcEQFDJTeWrlBapUFkpq3mWfvfzdoq8rq00ReMUhAsa
	 xe2mIv9+Fz2flfGnFdFd9lReBdoEq3h33dcofhzU8RwDXUyEysztu5C096DNn8z/FHZ8Q
	 6KIOc7cnMdBLsgp283+T0ckXqC7axbGWz9td0yKenKyoDSBloHN4opQFQ5H9oV6z+bhdb
	 eKB3JCrymLueWuwHRnD4IMaMq+QROJFE3lRDHmOd/vdgi2qEHTjvcpBJZ8TC1Xc9+P1tw
	 lhB0V+B0Hfp0Vq5l5gvwLUuTo3DIi7QQYVjz0N7mfJt4YN+3iQG9LSyRpGAg0QsC2iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Hxz0Kw4/";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82526606A336
	for <linux-hwmon@vger.kernel.org>; Tue, 22 Dec 2026 19:54:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82526606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hxz0Kw4/
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd84544573so8761065e9.0
        for <linux-hwmon@vger.kernel.org>; Tue, 22 Dec 2026 11:54:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797969263; x=1798574063; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vfARv3cmXGtbdK03LR9W42abbTLM5pNnwa3TKXQgdOc=;
        b=Hxz0Kw4/TC2VNO53VcMLsxy5N9P3SL/OA2SbgEb8sgWtT+3cEYVrzIpNzFuzbyTPRA
         pUY+0DpCoC/KsMysPSUvsTY7zZfKMGGJq+yOIuSq+fJCi/nRjkXKoVaLkhdF8kfOpMlQ
         oVtf/RGncw+y+svzXbKz3YEumZ468EEq8aax7LXXpxdO2yR7dRfl2ZY4q0TLjhWAO1h7
         VMKcARyt+SVxwxedtPsaDcYOWCIBcjTnj3MTw+ej5PW2+bekvVPWIVx9TYlySxrLquy9
         7Wpi537AsRzMGrWb46hhyMzr5t90LVROpgAVh+12kk8+AvbPXxa13NN7qOctmvp6Lkhd
         Vdow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969263; x=1798574063;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vfARv3cmXGtbdK03LR9W42abbTLM5pNnwa3TKXQgdOc=;
        b=gYgwfm5mNXHXvSnFhTO0wNuq1HYAEYQQ/5C1XTzr4hXm3Vgc3gyC1wpieZQz5KsxAe
         Ot5CkfcAvPKp9Ik1MVOTFrnprBGTBs6ZwXhIL90YfjXmC9yku9gVukrXZ9NK5orYMeQp
         dE9hUQ2JUoWyTng6hl6svmqXQl5fEYigk5DZA7mSHRD9ZxQh/dY5ww2/alUdfpPW19JH
         LDHYnpeacyFgRGjPikqehCvIEPtdFMgE7Fm0QIr8A9b8GJ+VVns1KrqfbXhE4O3zCIu5
         Cr09ifFAMFt17GZSRLFFwJyHXSV4BLvvRwQEB2MVd9T6Kx7YUGv/tYjCqCAOvpSaojSn
         OswA==
X-Forwarded-Encrypted: i=1; AL+hErHpVkpHUxASZ2e77MGgrplY0KSP/+xExM0E3Elm9noq/1y/l8FtWr+DPIh2sQ7UZhA9+haqlexTkrG4gA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFEFBcJzIiWVjVR2Im1jLpaORdQLd18sp1m+cxMONXrWHfTQr5m
	+uMfR8bqjNSvC1ej1bIxa8fhWn+VB61nrl5mddc4Bj1cPNpwl4FpfEDg
X-Gm-Gg: AZFdTZdnyqu0lX//bOPG0kus0xyLMWhg0IcOPKfThxx9sa8zC0RTV9W7TBrBC2kLQ11
	QpYXONy6ZxZpB9tHe74cIcyXS+7P0/t9QXjaz3F2CuwpeyVfBxTCyhgXt3NrEl9T1PN5HTPtHnm
	sJG+S5XhWiO9pR5/79vIdeVlCNHAdbz2gdj1FIOjsjtOPRd0vZFix2IT/LQn9nkHewhUKktgUIb
	ITUN5ijmQkAIHg9AcjDq7Wwpy5x5qp/JK1sDFs3OPc0gzst+NM5By1pgyEFVLeoFy0OqdNp1QOP
	Ui/iE/ub5JDOHlEKgpczjO6CtiaqahewLqFIXnvj/wnWL3BluZZIcybp3bYBNKGYd0t5IzYQOoo
	4usU3xNvPyT8I1r7ZWWbtLYNP0vS/+1j9nJAON5est/Gz6C80f6fM1c3ErL76WGqfFl/x9jQWis
	5crZyzmUcbrLhowDK+Qp97zht8aiwAN3ZB+xZxylLrfAZ/IdXqoEda874lT3SkIsxZrijR6Awyf
	XOuFX21GRCFD4VNEDjXD/FQLabx7M99C0h8FakAO9f5i3pWuD3/N/xvYjdFguownHU7B6uc6nR5
	tYDzN15RFP84W3kOBKqGlNkcf438RsuaxWxcHE1vhptvRUcEhJ9DjMqx/alj2XFsFJAKvEBJCsk
	1cCGU1KnUUtdpNULqGzlFpinUrWiWYQzcJObXYIwIGj8BdDw7RVip95pYo49VkBTJ9/FTbdeWhj
	yHGKx96xs=
X-Received: by 2002:a05:600c:4ed3:b0:4bd:b775:74eb with SMTP id 5b1f17b1804b1-4bdcf8b89fdmr63664795e9.29.1797969262695;
        Tue, 22 Dec 2026 11:54:22 -0800 (PST)
Received: from dev.tailad3858.ts.net ([158.47.184.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm143084585e9.13.2026.12.22.11.54.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:54:22 -0800 (PST)
From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
To: Rong Zhang <i@rong.moe>,
	Jia Ston <ston.jia@outlook.com>,
	Punnay Sharma <punnaysharma805@gmail.com>
Cc: Aditya Dash <mradityadash@gmail.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	Ilpo =?ISO-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org
Subject: Re: [RFC] platform/x86: lenovo-wmi: fan full-speed and WMAB fan curve support
Date: Tue, 22 Dec 2026 20:54:21 +0100
Message-ID: <20261222195421.637346-1-karpenkovladyslav227@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <5ebf4df266bdfab20959666ff580d69e8d8fdc6f.camel@rong.moe>
References: <179757393008.187073.10858116710642468145@outlook.com> <70f23ffbe516d84d07449f289428ba60fc4f915e.camel@rong.moe> <179761362567.524388.7867011146823368110@outlook.com> <d4fc64eefbd820d20b16b7bdf0d537ec3ad2c8a4.camel@rong.moe> <179766483640.696560.5163132851603718041@outlook.com> <ea992220d8861a9b4cb2ea044c8bf73d4951720b.camel@rong.moe> <20261222003038.2765283-1-karpenkovladyslav227@gmail.com> <5ebf4df266bdfab20959666ff580d69e8d8fdc6f.camel@rong.moe>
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

Hi Rong,

On Wed, 2026-12-23 at 02:41 +0800, Rong Zhang wrote:
> On Tue, 2026-12-22 at 01:30 +0100, Vladyslav Karpenko wrote:
> > - Fan_Set_Table (method 6) accepts mode bytes 0x01, 0x02, 0x03, 0xFF,
> >   and 0xE0 with no bounds check on the level values.
>
> Could you test a custom fan curve in every mode and see if it works?

Tested on my Lenovo LOQ 16IRH8 (82XW, BIOS LZCN45WW) at idle on AC
power (pwm1_enable=2) using test curves that are flat at the low points
(so this checks whether each mode applies the written RPMs at idle, not
temperature breakpoints under load):

- custom (mode 0xFF): works. Writing levels [8, 8, 8, 8, 8, 8, 8, 8,
  9, 10] (3500 RPM at the low points) ramped both fans from 1700/1700
  to 3500/3500 RPM in about 18 s. Writing [6, 6, 6, 6, 6, 6, 8, 9, 10,
  10] (2900 RPM) brought both fans to 2900/2900 RPM in about 9 s.
- low-power (0x01, 3500 RPM target), balanced (0x02, 4500 RPM target),
  performance (0x03, 3500 RPM target), and max-power (0xE0, 4500 RPM
  target), each with [8, 8, 8, 8, 8, 8, 8, 8, 9, 10]: the
  Fan_Set_Table call returned without error in every case, but the fans
  did not react. Both stayed at baseline for at least 25 s (1400/1400
  RPM in low-power and balanced; 1900/1900 RPM in performance and
  max-power).

Mode-switch persistence (unlike Fan Full Speed):
- Switching custom -> balanced released the active 2900 RPM curve (both
  fans dropped to 1400/1400 RPM in about 17 s). Switching back
  balanced -> custom without another write kept both fans at 1400/1400
  RPM for at least 30 s.
- Writing mode 0xFF with [8, 8, 8, 8, 8, 8, 8, 8, 9, 10] while in
  balanced was also ignored (both fans stayed at 1700/1700 RPM for at
  least 25 s) and did not take effect after switching to custom
  (remained 1700/1700 RPM for at least 30 s).
- Calling Fan_Get_Table after switching custom -> balanced -> custom
  still returned [6, 6, 6, 6, 6, 6, 8, 9, 10, 10], and calling it
  after each ignored write returned [8, 8, 8, 8, 8, 8, 8, 8, 9, 10],
  even though the fans were not following those tables.

So your first condition for not enforcing custom mode (the firmware
keeps the custom fan curve after switching modes) does not hold on
this BIOS. The table was still readable, but the fans did not resume
following it within 30 s of switching back to custom.

> > Level 0 gives a
> >   target of 0 RPM in every mode. Level 1 also gives 0 RPM in quiet and
> >   balanced.
>
> I assume this implies that the 10-point RPM ladder describes level 1-10.

Yes. Fan_Set_Table maps level N to entry N (1-based) of the 10-entry
LENOVO_FAN_TABLE_DATA ladder for the mode byte. On hardware I could
only confirm it in custom: level 8 gave entry 8 (3500 RPM) and level
6 gave entry 6 (2900 RPM).

Note: an AI assistant helped write the temporary probe module and test
scripts, run the tests on my machine, and draft this reply; I reviewed
the results and reply before sending.

Thanks,
Vladyslav
