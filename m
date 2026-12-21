Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892536;
	b=pgisWwPiOjmmt/wTJrg4hILC5IH0XB10Fxo0p5NvCIasTGcdIegrax8aK9xOtm3R1oU+
	 nUpufPTpeRNlCu7U1zMa/mdlCOTd/j/9uVmuUNZFmcKBtAhTQEsvJl512WGUjyrVDDrEk
	 Ke3CoJbT2+ARPXGAbpow4Vn4vNBn+V6oti9xfGoZqzfzjMF/TKlBWsPJjqGxw4f1SCD9P
	 VGf0ozPQ8km/a/JVaUmL8W8zl4xCjZxytpRMgIwTDY/yJ5IHgJhKld0mNQJ5rlTDldYgK
	 aM/4zUx9k46cBZA11xvG9iH//dVdT6x5VFtdznh67yzz6qdWseWP88D5Wkfb82rd0Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=drZEgSQK1Lk3ZyYC+DsKRLnJjHwaLloLnwmW4bR+YyI=;
	b=GeLKawpkle6iXOmsxtL29UyIotc59huvzIpF8WqUBdgiH2Q0GG1OU/9L4o/mk146Bi4h
	 cLeDbMPl3Oi1p2FzoRKN9wF1+1QzOyQFvSIjc9eK/m0qqtdiS2DcGvdg4yNmE6yf/c7FM
	 hNr4oBwJhDPWnNg3ZwwiRjGivnXOUkmEeXtlAVvCFWFhIgqRqp133hSXoRddiHHeFKdDX
	 7q0hye7TtZ6jnSVOF6QOeIe7zi6oCqYkkXOaWIcj7h9EfwIwSeLqUcX7zLx7L6ouFcf7M
	 0Qc4syXzBdaxQ1yaIGWWpU/5UtSek2Dg5AXtzwWNcrhWbNMhD5OszufJOU6cY/MIq+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X0uJrVNc;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8696606A333
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 22:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8696606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X0uJrVNc
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a2761c69fbso360133c88.0
        for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 14:35:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797892535; x=1798497335; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=drZEgSQK1Lk3ZyYC+DsKRLnJjHwaLloLnwmW4bR+YyI=;
        b=X0uJrVNcGxRnRuw2pkG2EFNKoPcv38iBCtirCI3GHHa5ZmsvdAMEJcfcN9zbXXG8fv
         oCORCXiiLJeC/m7Mejqmd+zCuUCqvxA2wSYas8kgwYFg3TDoTHdf4MjOXccdzSW9AHYE
         NnbFIy8UIfE7rK7pL/QSvy2a67siP3Lh/tY+MKxgig25l93fKwk8S/bUW2sAfStmEmVj
         THBlr+Gqmmkbax7QXWzegg7wyqDCCbAbPw4vxmHMHhJMhE+UAge5ojWyv+Yh1sP79ZyV
         nkAUZb0QmaNi+A4t8G/MOs2Bru86wM15ph2yDJbt4qOfbA7mnfzagBmAe6E1LxoeuCAT
         y/qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797892535; x=1798497335;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=drZEgSQK1Lk3ZyYC+DsKRLnJjHwaLloLnwmW4bR+YyI=;
        b=abNYh/TDzyg9M8/zqczesgendC17EdTw1l0XE4Q8lVf3a9aZdVI5VMcr2sT2OilZd8
         cSREwA5GlnyaRUowVTE1iDYCPzYi5iyboMbytZo8PO2RdeWPs/WAsiFHQockciAq39AM
         0lCemu3cUh8L+yXkbLdTs4NzUZQf0tyA032bNajwDwIcg7SNqBTj790RdQS4qj9///dw
         8CM7JVCzT4dWRUzm73SkqhB2X5DPP5bn6Zkk71nmlT/Gktx/r+NR+ejFzaQ4YK9Tb1ZT
         rzOX5l0Jw0vco7KqvgWN/8W+85icR8+mtdLay26uZZQa0vNuFx+h5NGgEn8ONNT0HiDP
         Gv4A==
X-Forwarded-Encrypted: i=1; AL+hErGlKKokMSpYx2uELFrAigCdccBEaQY9RgR5y65bSv6r0WQF1s7BTEDPihBO6dok9znt6r59EIl1l91pGQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG1xwk6jNRBImXcVJN9+8qtPxwhRmYRDq/k9VQov6KrXYrbHjq1
	79faPkJK11uspE4SsmfqahX+7nsCAWuiqrNKxqAHZs9fBUNO79lvyC8n
X-Gm-Gg: AZFdTZfJ7pJbtn+D8CYnb9E9RspW/ozKKBk5JMjDdPO6aAQ1iDsQYD6BAuM5U4SvdN0
	/6tumHiBWFiQl5FAW3zwuhm8CeBaZ5K4bgoMVTJnnv1ptDFl5SqgItXTIo4jNUBu8I0jlGiL063
	H1bNPfRQsIwtXGMd0RQ5lAsErIaEow7OdUjmyldxhpj78KgiBKMHpeE4jhqh4KHkG8Pbllsfu4k
	vJGBTYDyrYjsNqVwdJkXMnnb4OVyWioFn0Hyanp9IP6teMIelaXT0gi1XFh5VBp5JnixYa8vvF0
	0cyQ3sFqJgOSQgZPbF/KJYe8vhB/dS0k89Q1QTRVpxKxd9TDZWcPOzkX0dtFAyhkAXajEN1Q9y+
	1XUSBuClWrU7kbsOMudpN7/iu3BuzduvY9O3N6VnXKA68sl+35/4SoL9qdtfzy7nB47kYZjjLuw
	kD9eXQZQkQAvAeBKCEh89vH6/nMMVhelTBcw8aZq5rfDm1pRaHXpe8FludSoyRPURcsRsB5Gtuf
	jp3atL0TniKEsKeY7fB/pZiM+Dr96VbGLOdv0blrWLr8LqrckV8wPScHyxQrVtYjE3d9/ql4Lg0
	ogOfR764nBY3hmEHxzJW2z1YDUdyLBOedyXogD9m6wzBG0ZOWs0YuHb6zW+6cl2PMq6VbBNxrPV
	vhHiWYCkIbAekms9xGr8qdU4G5nwFKUvKTrz68upKObzQdqHjKhqIBEnt1Q==
X-Received: by 2002:a05:7023:e61:20b0:1a7:78a3:bda8 with SMTP id a92af1059eb24-1c9b8752e66mr25641c88.27.1797892534645;
        Mon, 21 Dec 2026 14:35:34 -0800 (PST)
Received: from lenovo (r186-50-68-169.dialup.adsl.anteldata.net.uy. [186.50.68.169])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm27329155c88.6.2026.12.21.14.35.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:35:34 -0800 (PST)
From: =?UTF-8?q?Luis=20Felipe=20Dom=C3=ADnguez=20Vega?= <ldominguezvega@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 0/2] Add Bitland EC driver for Lenovo ThinkBook 16p Gen 2
Date: Mon, 21 Dec 2026 19:34:27 -0300
Message-ID: <cover.1797892432.git.ldominguezvega@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797890969.git.ldominguezvega@gmail.com>
References: <cover.1797890969.git.ldominguezvega@gmail.com>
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

Changes in v6:
- Shared header: use sizeof(*val) for the read length, and a __be16
  address with cpu_to_be16() (a packed struct for the write) instead of
  open-coded byte splitting (Ilpo).

Changes in v5:
- hwmon: drop <linux/mod_devicetable.h>, <linux/auxiliary_bus.h> already
  provides struct auxiliary_device_id (Uwe Kleine-König)
- platform/x86: drop the duplicated module-name paragraph from the
  BITLAND_EC Kconfig help (Sashiko review of v4)
- Add Guenter's Acked-by to the hwmon patch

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

v5: https://lore.kernel.org/all/cover.1797890969.git.ldominguezvega@gmail.com/
v4: https://lore.kernel.org/all/cover.1797215076.git.ldominguezvega@gmail.com/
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
 drivers/hwmon/bitland-ec-hwmon.c              | 280 ++++++++++++
 drivers/platform/x86/Kconfig                  |  15 +
 drivers/platform/x86/Makefile                 |   3 +
 drivers/platform/x86/bitland-ec.c             | 427 ++++++++++++++++++
 include/linux/platform_data/x86/bitland-ec.h  |  55 +++
 12 files changed, 905 insertions(+)
 create mode 100644 Documentation/admin-guide/laptops/bitland-ec.rst
 create mode 100644 Documentation/hwmon/bitland-ec-hwmon.rst
 create mode 100644 drivers/hwmon/bitland-ec-hwmon.c
 create mode 100644 drivers/platform/x86/bitland-ec.c
 create mode 100644 include/linux/platform_data/x86/bitland-ec.h

-- 
2.56.1

