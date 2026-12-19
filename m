Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797675235;
	b=qOOyK3gVkdv9yZB8g+pv96fedB3Acfqpol/ak62bqu29dBSeOO+BuAJTHVG5Da/3HW77
	 QnxKg+MhxKChodzXbffgoA7LEpLtvOdrfqS9hKkjIu43X7dMqcTjXB0kKOLcRuWrI3mFZ
	 cHyq64fV04ebdbaRdo2ROBma8IKFBZT0TA8ZWAEXkv0xZ99BDQAULJ957RYlQN4s5N0C+
	 wrIE7d1euO8JCGQ1g6BbOzFbkRPlVpSXu1DZOKDjG64t9yDcwbz6FobWae7fw3diCqiB8
	 wML7dSHtwvuSB0cl2KLuVTLEUuNrOB8g7ltdSfEv9bF03hNWD8zNSTvwYoB63yj6Jrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xrU5BSo9XXeqJMvg8pkASM2XIDBnC25ltKs7+21ZGL4=;
	b=1oKlfyNAwd/o9J1o9rQz/ljjBB8DrTVNcbX7S0AqypIUQnBEU31NkDrHJ3ZVCzfT8crs
	 BNW5KyW9VbNL18Z2Q7BdCBRfrYDvTz/Wuh+eZyBNBpNrFt366araovy7cLQYgrME9pnDY
	 w53wpSkCWKm9Xo1GZOK108B6D5JXPRAYW0+897P5fZ0SWF8ZikIxmqs+2nb3UWGiT7rKa
	 3GubBQTrrdcFqNzBkDbSBebNONVgiPtrR1N08pg5wuDbR5tciywsNcBEX5jAqUbd2cPQa
	 3kNT57x9L1vaEd9y2u1nCgvrU7XgvWgQ03EgXPKNVNrOMpfDlw6ee6SbBulSbni5ZWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q6rElCve;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37599606A332
	for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 10:13:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37599606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q6rElCve
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-56030093250so40835991cf.2
        for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 02:13:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797675234; x=1798280034; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xrU5BSo9XXeqJMvg8pkASM2XIDBnC25ltKs7+21ZGL4=;
        b=q6rElCve8zajUiC0AclL65Tf+GWKAgJs0ZNT2rdZVQni5NZwmiCAiaefZQWKL5FtW/
         3Lpygro1aBOtx3jwfeilBIKAZgEBk8iKK3vT5yn8JCw52o0pVRVkitUefUGpTNEWoZS/
         /rWltgGg61BiL1HZVSdCjcKx5Uoal6mGD3crjMekgu4q755nHEh9PDLtA3RXimo0Tk5s
         pKWISuvOtTIYfr+PlwZi5fFiff1CVgV4AHKsFDO3d5o5YH+t+vhw99UdYXtq3k4NXaLM
         kbVtY2xJa9zpNzZ3Ji/Xbf+UgUUYxywsJSb6+S6r9fm0TC049qoTuefIO+jp4wE2WeIW
         bFOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797675234; x=1798280034;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xrU5BSo9XXeqJMvg8pkASM2XIDBnC25ltKs7+21ZGL4=;
        b=mP2wdVPx6tgcQ6Qfy4SAwzf1iQcRS37E3nX/sS5v7ifdYoY/Z7Tox2JhxUYGuzVBZ4
         SDF0UPtAbZm6rMHMZFU/eddKWAHeLQzuCxYZ9qyAzlECNIiIWOvl1tfB0FtSBYzgLhi6
         fQ4JpG62ic8G6Y78PUGhUBYeswdWhapd2X/c+Te3R3GQgYgG4X8l2REtUc+u+C5tWI6g
         qOXAEnXvTY7nBLSwJdxQBj3btC9ZfBWXt/tio2ebO9cPJ1mIc3yCnmW9jinNwlIQvey6
         014A5qE3rScl/x87mXYHzAp5dQol+6JD57dirDciZ7BxUc9YAHImvnXIJDW3ijh6uU6o
         V9ig==
X-Gm-Message-State: AB4q+uEOClLcD5lHWEtlnRPojmHr/m38ASGMq4Cuz/O8ELMGSW0P80/Z
	lbg7ugAoccoSISjJNzjiXaekd+HnrjO6apZYH7G1atWGncMpeC6luULS5mx9g2KkaYdedA==
X-Gm-Gg: AZFdTZe8RUWionhor/QXwpXLUiHZrPMDxv0GLJB0U3+JgmltzHlTfrmtLmwsDK+Qpqv
	Xl9VE2xy8RiBDEgKutll2u1aSWU67RC04pflb1gKbvsNthlchQq86g5hrglGT87CFrzeIzh9ppc
	bqZ/DbxxnENVUcbENlPf+OxYjqQ9loNUWYX7QjeSToy8YWmv+BoiQCqygEkIHTXhIWOvpi63Li/
	14+bX8vm09DUO1gReGCKB3N9IF5VzUCNvE+BrF27oqipw8GFKxG6VKtSxwmWp7bXnIT+3IZ149m
	bx4AvNJOdib/O2b+Z6CJPxtOZbX9vvDQCNHABwhR6qbRHURYEmizCWRyZyqhydaim5QYnF2oPzH
	GiCmW8xDejiwCNMTYQSOM0DJH3OBNUkl9gsroM1oGN51gBQZISH0uE/FIP6zETEZCAR/ehzQrkg
	6C8YHHZJhwnoB4nBGdp40/f5YQmLVbdfYNAkP7omIIvourDyeciKTd4XrmZ6MnGCH0vVupBUcHj
	2/kzI7+Rb4XZjopQwbh2Hw0KjAEagmzfplP0+6tq9mukesehFckik0YyD7aOpnkZIVvzu74clq0
	F+ML/uwcedRUIy8CtEfhHpbHXDHo0dG6ZvZXW4eTv70yBHIzj88a0MmDkVUgZeAKV15ZgAc3WZU
	T3sxiwm+hO546Siv6TH9cyQ==
X-Received: by 2002:a05:622a:30b:b0:55c:bc0:63cc with SMTP id d75a77b69052e-5606c38e558mr15542521cf.6.1797675234125;
        Sat, 19 Dec 2026 02:13:54 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c091:400::4:7657])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68591fsm12152961cf.27.2026.12.19.02.13.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:13:53 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	Jonathan Cameron <jic23@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC/RFT PATCH 0/3] hwmon: (core) Add IIO subsystem registration support (HWMON_C_REGISTER_IIO)
Date: Sat, 19 Dec 2026 10:11:14 +0000
Message-ID: <20261219101114.407717-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218184630.3957362-1-linux@roeck-us.net>
References: <20261218184630.3957362-1-linux@roeck-us.net>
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

On Fri, Dec 18, 2026 at 10:46:27AM -0800, Guenter Roeck wrote:
> The hardware monitoring core supports HWMON_C_REGISTER_TZ to allow drivers
> using the with-info API to automatically register temperature sensors with
> the thermal subsystem. This series adds the analogous HWMON_C_REGISTER_IIO
> flag so hardware monitoring drivers can automatically register supported
> sensors with the Industrial I/O (IIO) subsystem.

Sorry, I am late to the party. I have a draft of HWMON_C_REGISTER_IIO
and was waiting for the SY7636A series to land before sending it.

It is much smaller (about 100 lines): it only registers the polled
inputs (temperature, voltage, current, humidity) as processed IIO
channels. I tested it on a PocketBook (Allwinner B288), where the e-ink
display driver reads the SY7636A panel temperature through
io-channels = <&pmic> before each update. That is all my use case
needs.

I am happy to post it if it is useful, or to test your next version on
the same hardware.

Thanks,
Pablo
