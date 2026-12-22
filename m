Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797977551;
	b=ZpVAON4XyuwZyh+gq2gVuOm1AlotlrvsPwCj/SnMD3yv4v8mK+crLgDJgSjC7SqY0is8
	 RY2z76tLJohDxbXl8cggwBzoATE2ewsNXUe+UHbRg5aOgINjKuT15kuCLFMaKsoOxzRXs
	 r1HqRtes54Mf6+l8k4j2x4ZNQh8D4fgECBuyWzpLhuBwtOF+NyKVOoeATeCFak3gjCZgg
	 HTcl8ExcBoF6FXwi+ug65gA+FI/UpOWFuZsols3e8Liiecv2JhVJ9ApxSLEpiJ2IVA7ML
	 VRkm/Rkt6pqvzMNguELrOXyj0HTFrhJCy79UTGu+oQbKGh3Rt5Tzp0Z/E0EXNmsIZeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797977551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0kb/Mh6yaxDQ5oQrer8XKJULNag3wqFssT7v3tmNH44=;
	b=WPPICZZHPeh9BbXu+7bC7DfmVmG39u/qdybczTgzxiwgmnahFQOh3YPX0zqjWGiLLO4W
	 hnChNd3x3ddt5b1fEKBeIDX0vHdX7Dd/3WC6imfAmjt9kb2XnVeexAD8in/BGD7nm6bn6
	 1hnj9TU77V+YaoCS1XP2CLzu1z6vkMmE3O5f/w0PjstC1B3LHELiFTTK7haY4EArU8pAI
	 0ghZCJXJApiq8fF9uc0OzOHVUoY8YXHAanzNHhaS6GIYFjcZisyS5aXwEme7DV690HjL4
	 LKn12ZdP5De4MZznXSpC+AYFi0vHG+fxF7QRCe1r8SriIHc9lAXYz0SMR3bO8ytv/Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xLErTIqw;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 480F9606A31A
	for <linux-hwmon@vger.kernel.org>; Tue, 22 Dec 2026 22:12:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 480F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xLErTIqw
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so9590795e9.1
        for <linux-hwmon@vger.kernel.org>; Tue, 22 Dec 2026 14:12:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797977549; x=1798582349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0kb/Mh6yaxDQ5oQrer8XKJULNag3wqFssT7v3tmNH44=;
        b=xLErTIqw2M+HQknspiIYr8327hbfjH6AedE6rHXQia/5iBNL9/Ychu3gAGX8NuBZ3F
         Q1hYOX7dXH82z13s5Xy9ZKbFub2kWKlB3Clyqz0bYXnVUxK2oNqyRjazImZZ3+7YFnqS
         9Glv9sxd0BYIw+8odmuZ1xckTSL4fR6877YmY4h1jwx3shaGivKQmoOwx8C3f0s/bIKT
         JUL6Gh0R7DmHChLJlc5rGtHlDQ4MVtCc+GdE1KSi3SB5hvH8W6Wb2v7A/X17eVrpP3wu
         3npcdsTPa3oMPGnUqQzdvajWgF3dJiAN1rc7TQv9U+/zpWTonFdASTUshZ9U8fhr91Rq
         uQ6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797977549; x=1798582349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0kb/Mh6yaxDQ5oQrer8XKJULNag3wqFssT7v3tmNH44=;
        b=JlEh+XH0nOyFfYC7KzcaoKa/+VzBznhEqJyhK7pFkxvALpBamVwcq2zmwm+M36xsXx
         H2BGy/26FO4GR0+X5RIt8xf4njHbAenC0WTSf90CcMTU6zCuetoJQ/Yk7glkjdsCSll1
         qoL/smN4GITHcrHGaHi790TfuqJPPxQw008vjYkf6b9Q0xq8WnBzdPNszVjBtoQ8+S9m
         hqZiVP5kE9JRTW40Ye4u4SXcK1CjkLUW8C+RGdvY12mvhwdcBL5mvpsHxeW1SVfIM+6W
         FKyfjOzcQl6icusjkPJa3VWmqPrvLcOcNUaxEMe6P3RSd1+bjOD6tEAZgX4oKLvYX7lA
         6FpA==
X-Gm-Message-State: AB4q+uFPx3dBdFIRoaK3hygxyjbgWKkeF6yx1ILWEwWkXG3P6MgMbw3g
	ISJueqOIVfnf70r5nkbjodi29o7Gg2R3Ssm2gar7QIv1s0rXGMq8I0A5JG3+8Z4k
X-Gm-Gg: AZFdTZfSE3xdHWYelfObugwE+p0QQEbOBcrVn60IWIVHKCB21740bcUYCfJglq5xuVR
	BpxcAuuM1gnkP2tP9nO7r6EDiAlaWFTuXNpFoTT3PTH2kzFfNfRvv2bhF+p4rg9qM4kmMPt+bxu
	Kee69G6NoPWMfTtHKNY3Z60yIWaCtN6qcwm9OCvM0JVTuy4WWYyJN/yeB4QIdbK66KbrjEmeZSX
	TMxG7hbaNlsuE6c+dkqPB3caUa1BlNz6Pn+TQa+Qixz6aB/55YP0NOnTKdTH0QHJXa3imrL/TFt
	6fsYty3aiNQv5xBnOQZB3KHOiCpvRchTmiRLjHgkV250dr6xOuEjrhotjgxV810A9X72hGFI6Tl
	KdRbFSYxiVm9yiBhQ1K7hSE3fh8dfF2ySMJj/ctvBzyhOupsoFmBUEIhQ8XZKkvLqb0K+WW1QTP
	4R/q/3Kj6EEug5PjLoOJIhhoFMmfxoaFRV551SF5gx054d/bJtwpL6sRQoufKRUyx5a+g/XJ9DB
	Q6f0V5avrK87vUVkjI/9Q5QsRA8GBhWf38OgLHJJIqguxh1CvqbNC/s2M/O5AcnC1NGOTpsTwDx
	9/XouuchWCK1P4FlxA6S0acVZtDi6DItQaJD+2tZvNalwPuW8PXTMVqiOcf//fMszPhK9EpUQym
	1TwoA+mLJk8VO9MdcpYUVIYMSpl14BL0=
X-Received: by 2002:a05:600c:1d02:b0:4bd:d20f:7991 with SMTP id 5b1f17b1804b1-4bdd20f7c8dmr54903095e9.2.1797977549441;
        Tue, 22 Dec 2026 14:12:29 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm295633905e9.15.2026.12.22.14.12.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:12:29 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: linux@roeck-us.net
Cc: linux-hwmon@vger.kernel.org
Subject: Re: [PATCH 12/14] hwmon: (tc74) Register temperature sensor with the thermal subsystem
Date: Tue, 22 Dec 2026 22:12:28 +0000
Message-ID: <20261222221228.3225186-1-killallthehumans@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <5be78cd0-d4ab-4360-b051-6dd35fad0240@roeck-us.net>
References: <20261221102225.3299763-1-killallthehumans@gmail.com> <5be78cd0-d4ab-4360-b051-6dd35fad0240@roeck-us.net>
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

> I have been thinking about making this more generic, by checking for
> a #thermal-sensor-cells property in the device node. This way drivers
> would no longer need HWMON_C_REGISTER_TZ in the first place.
>
> I plan to apply the rest of the series (unless I find problems with them),
> but hold off on HWMON_C_REGISTER_TZ patches for the time being.

That makes sense, feel free to drop 12-14.

The hih6130 and shtc1 bindings don't currently allow that property though.
I'm happy to send binding patches for those if that would help, and to test
the core change.

Thanks,
Darren
