Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215134;
	b=wAQ3iqg9Yaruf642VqvHDKd+U4J8Kihd65oT3hqpu1UYuha27mSsPwxzb8mXiDP0ycrk
	 8Buh1HrB7EwsFx8WWscs4+tgUCdGynz9FlYW0nWkvAJmGAgz3FRBreo8F6OGAUi8nGuRT
	 pZ91mCYRdFDngTKuF580HH/LJZdgEEN6ZVJwCfjEMMEy+M8h3VkU0t1MPJherJssP9zSP
	 wbuIXc/EkTpxWAJDxx3h64LfmigIZzgzbXmtt4C65PJlva4NOo22GjVBW02bFM3ciJXOu
	 O2QJaXsHneFLW+RgNXVhk3qnLKNbMF5mM6nho1rC5uV6LhsLePt0dGXRC68Gkwt4HBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2mSwP6ExQfZIGNM+Syig0y88oaqkX9mEeOZEc300Mow=;
	b=GLJ8282VJkG9+AWFBV0CToPDBY2m0MX03S5abaxQp0i6IgswxWXuoYK616RjDTTI8Ca9
	 wRyfPpaGaevZ17OZ8LooFErc4t9yfpCbi7od4NibFODdYo+vW2NmBKawYxrr4DYtKL4Rq
	 2z+vz4gCWdo/F1/x+X3M5L0x5LztUPoSNMBNYiwqwlnirdHZmXyTqSGBSUriuhH6UDote
	 LPLKnQWx5Ohlnb5FzSZu/YEWBBOFEtSqY7BACcaD4jhyscBsFeFsqn5n6yO3cpzSOUkNe
	 ofO2da9DHeQdyVGIh01D0U/lLd+LvqrxRp008W8XBz+aeGo+vy+rbOVEEF39AJOfsTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JmTT+9s3;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D34606A32C
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 02:25:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8D34606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JmTT+9s3
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b62e916f9dso2072566c88.1
        for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 18:25:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797215133; x=1797819933; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2mSwP6ExQfZIGNM+Syig0y88oaqkX9mEeOZEc300Mow=;
        b=JmTT+9s3bgg20Z9+2hpXjBUTK8YRvI53cA136oir5zACcAL+QfcRv3wLfVK72UTPVb
         apOMqZqxDNq6QSC+kBbLVkZZDCl9U4XARHyg4zJYv1mI/dvKRwrtrSSQkSPmxYEyy9iE
         uj2l/AYvPlMjkqhAZX6lggvJnJrMNGHgWzJP4hD+VtVLWd13dSV/jrrY8rqeuFKZbpjA
         W+46PYuUbAhCSN7cMxrrKTE0GytABJQKIO1xp6PiZdn94QxFNckzEVxrBmaNgT1MNm7K
         ZWG73RoE6dauRrzKzYNOyy+4hX5p2ec47fI/Kb3/k0GYTlFVVdiayw2F6SrI4Vq+hAEz
         sf3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797215133; x=1797819933;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2mSwP6ExQfZIGNM+Syig0y88oaqkX9mEeOZEc300Mow=;
        b=NKVq/SOlrxl0CMz5y9jx3BQaq5Q3IRT7ZK5q27d3qtVgU3G8j7Svtu9RYgFqTUzNiL
         wBy5njrJR8lUcrYizmsYjFor3bofdaXHAYFsIoFw04l4zEVs9Wi1TVd8nN5o7loz4tmG
         PoUm1kjT6/ahVaFgcj9r9vuQ0bFaPEw0SDNWFHTduf0doM2Kd3lE2nH239MMtYsXC944
         TFGSx+2epnp0pzwWJxLSAiGwMDPGn8monRgdRRG+eThHP4vek0wS1TqHn+PbXAPGZL7w
         heKXqn21pc9lQwB03Ab3uLe8FbuBv72HDgwJSV/hWx95vWfOBqQ0gZ1is5xBc9UqFue+
         mWZg==
X-Forwarded-Encrypted: i=1; AL+hErH+zWp44pRqSA6tGdzit7klbu2uvMhWbhFnfwVada7c5Wi/nsgzwbszsZcwSaMVFGB9rK70UU2MHmSLEQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFOyILbWkxKcKjLqNkzCQyIOmgDFzSKP2skE7jFU7rp7ZMGFxu/
	tETiINm+2/iaQIjP7FhwvPP6zDwMpC4BjRcfo6sPWe81+HzR5TW/MPah
X-Gm-Gg: AZFdTZfTP5/WcYXWfeHOCbR0ZYolNrEvk8+M0nhcJPbIY6IRcvS72G8Kj59R77+LK13
	W1kBwVvHVY39sBINAxhIftrzz4zZKHg5eKzddsG7QSRnNURZeHu4UTLqlqXKFpbk0rFdLCK4dAm
	Nl18mJFbodfOEUJaPZ05Ge5kMuAbuIaPjrAppGnbhB9aeG2A/GK6sM+KO9pgZn1xddekTQ6pVWJ
	wdNW18cFQWwGwnYRtvm2trsHQ6n4cE89s9A3rO/yqP77XpwcKi0RaPQ1PSVxkHocsJmE0AfhBrM
	dhAWRib4Dj5jRaM7ZBbgsnFLUwLKp4Wv4TffSPOqKfRf0i7lgtTmpGmEMD7tUBxpt2xnvV+g5O4
	igkwr/bHWWWGADYh5ljCcIVZ4yux0V9sgZ9x4aqremoD4W7SLDdo8WNu+Mqm+ijaQBvBB22evME
	gtttO8IQyYfzwLK8RCGlZWsFAWE/ZVWNhVQiLdNQEE8iKYR7NxzVdfGp34ZOgdxVVnrCQHKlJF7
	bmgJc2ZLMPmrkKBfSYKqUzy0gEKFO3c+Y0vyXC9YaFFm14O7Uzz5U0hl+yhnfqkjNr9/8S5TD9h
	za3+O4Bi8977IfQJgvYsc7S5KV42ji7ovcLuGAxKldyodzZT+B1E9B2zItkRfePe6OalLWoq7DY
	ypJqThAZ4+K+PgvQZH4QtWQTIgeoc6iRy5deKtyAd6mJqY6AY0efm+PL4p9Ak
X-Received: by 2002:a05:7300:b214:b0:385:cf42:9b9b with SMTP id 5a478bee46e88-389fc912834mr5926861eec.8.1797215132689;
        Sun, 13 Dec 2026 18:25:32 -0800 (PST)
Received: from lenovo (r167-58-115-135.dialup.adsl.anteldata.net.uy. [167.58.115.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7729041sm26966749eec.27.2026.12.13.18.25.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:25:30 -0800 (PST)
From: =?UTF-8?q?Luis=20Felipe=20Dom=C3=ADnguez=20Vega?= <ldominguezvega@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/2] Add Bitland EC driver for Lenovo ThinkBook 16p Gen 2
Date: Sun, 13 Dec 2026 23:25:19 -0300
Message-ID: <cover.1797215076.git.ldominguezvega@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213145730.1770845-1-ldominguezvega@gmail.com>
References: <20261213145730.1770845-1-ldominguezvega@gmail.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Lenovo ThinkBook 16p Gen 2 (AMD) keeps its fan and battery charge
control state in Bitland EC RAM that ACPI does not expose. This series
adds a platform driver that sets the battery charge thresholds and
creates an auxiliary device for the fans (patch 1), and a hwmon driver
that binds to it to report fan speed and duty and to switch each fan
between the EC fan curve and full speed (patch 2).

Both drivers bind only to the BIOS and EC firmware release whose EC
firmware was analysed (GXCN50WW, the final release). They share inline
EC RAM access helpers from <linux/platform_data/x86/bitland-ec.h> and no
state: each fan access is a single ec_transaction(), and only the
battery code uses the EC command mailbox, under its own lock.

Changes in v4:
- Split the hwmon support out of the platform driver into an auxiliary
  device driver in drivers/hwmon/ (Sashiko review of v1 to v3, hwmon
  subsystem policy); the platform driver now only sets the charge
  thresholds and creates the auxiliary device
- Move the EC RAM access helpers to a shared header
- Probe check now reads only the RPM high bytes, so a reading the EC is
  updating cannot fail it
- Add Documentation/hwmon/bitland-ec-hwmon.rst; linux-hwmon added to
  MAINTAINERS for the new files

Changes in v3:
- Reject an out-of-range end threshold read back from the EC before
  deriving a new start threshold from it (Sashiko review of v2)

Changes in v2:
- Clear the mailbox status byte before each command and verify the limit
  flags as well as the thresholds after setting a limit (Sashiko)
- Only clear a user limit, and verify the clear; writing only the start
  threshold without an active limit no longer touches the EC (Sashiko)
- Clamp the end threshold to 50 before deriving the start threshold, so
  end=49 gives 45/50 instead of 44/50 (Sashiko)
- Block pwm_enable writes from shutdown onwards under the hwmon lock, so
  a racing write cannot leave a fan at full speed across a reboot (Sashiko)
- Move the Makefile entry out of the WMI drivers section (Sashiko)

v3: https://lore.kernel.org/all/20261213145730.1770845-1-ldominguezvega@gmail.com/
v2: https://lore.kernel.org/all/20261213142924.1736593-1-ldominguezvega@gmail.com/
v1: https://lore.kernel.org/all/20261213014233.901273-1-ldominguezvega@gmail.com/

Luis Felipe Domínguez Vega (2):
  platform/x86: bitland-ec: Add driver for Lenovo ThinkBook 16p Gen 2
  hwmon: Add Bitland EC fan driver for Lenovo ThinkBook 16p Gen 2

 .../admin-guide/laptops/bitland-ec.rst        |  54 +++
 Documentation/admin-guide/laptops/index.rst   |   1 +
 Documentation/hwmon/bitland-ec-hwmon.rst      |  45 ++
 Documentation/hwmon/index.rst                 |   1 +
 MAINTAINERS                                   |  11 +
 drivers/hwmon/Kconfig                         |  12 +
 drivers/hwmon/Makefile                        |   1 +
 drivers/hwmon/bitland-ec-hwmon.c              | 281 ++++++++++++
 drivers/platform/x86/Kconfig                  |  18 +
 drivers/platform/x86/Makefile                 |   3 +
 drivers/platform/x86/bitland-ec.c             | 427 ++++++++++++++++++
 include/linux/platform_data/x86/bitland-ec.h  |  42 ++
 12 files changed, 896 insertions(+)
 create mode 100644 Documentation/admin-guide/laptops/bitland-ec.rst
 create mode 100644 Documentation/hwmon/bitland-ec-hwmon.rst
 create mode 100644 drivers/hwmon/bitland-ec-hwmon.c
 create mode 100644 drivers/platform/x86/bitland-ec.c
 create mode 100644 include/linux/platform_data/x86/bitland-ec.h

-- 
2.56.1

