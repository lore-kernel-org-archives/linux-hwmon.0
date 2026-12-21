Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846825;
	b=4pYZzQIxWU2IVaD/CMcJmSKKeept9V7l2eBUVIU/rxwNMfNZx8+TXq0nrZ9zgdNtdS84
	 nf7LveM4TbnwbQeA2HWi5u0CQbshBdCITnwfnD+k0IxrQ8INxFOLEy+B0o10jtjU53jG7
	 90I9etcoiSCmsnhmq7QP8jDef9gYCCQykzTUlQzzUkX+A3HkmDOCsn0GkXcmPkQdIoyIn
	 fzbsvur5I6C6YUP476d355BHcaa5Q3tavsrODjuFn24x5jZOhmaHfHcIz4ytykbTb0hDb
	 4H3h7oe4mrK5Trq/NcHUth42SI1WzoAjDwVGeT5vH8mRdw8sxOX+VIMyreFdb2QOTeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PCIgSRqyKuDyr5wBcOsgE+sgJCpwhRWZUb+PRQqVXgI=;
	b=o5bDIWHDnxCIc2kpXdjaCh/DzJThDIrrEWTiOGSCDZ34lOz5Qp/YsyuPQmtXH4yb94GA
	 X/T2orcIyGsV2OGuNF+IjAuAYl3IxwTR4LmjjTBajQOPrKPJHUM9CaqC+DezuRQ1ENXS0
	 PYOYiMYiJON037byRhlUqk8jXHaz8zfJXKmAWNFaA5QmGktwiNWSZnMU6MD1940fjHUl0
	 i/1LNrZGj9JYvW0dyeUET8baKjFvGuuRuKYhPgSCfqVETKYVPyiyQT0HP0Mf9XozkDT6t
	 nwpS1kBvfaUK5PlC9QlT8j3RcDA0KEyuIEBUTZAc1ZnIqKmslkGV0eWhtutSnAkjsXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KPHez4xb;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C012606A684
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 09:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C012606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KPHez4xb
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso22992965e9.0
        for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 01:53:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797846823; x=1798451623; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PCIgSRqyKuDyr5wBcOsgE+sgJCpwhRWZUb+PRQqVXgI=;
        b=KPHez4xbHNY3TB5PSR7rSaJIoFuOrMuC7e/QKQAqUFp+pnEOwtatM0b9Pw5Woqad4o
         xJHAPKcmef2BBPGKP9QSGL2ilZGrJXFoR4Jh9yDyUw9t4bRs9tJQctcEFiSmWsPwyGGA
         UdneoUBrpE1BAxKR8lBRQG5n275creJZ6LYDKBL5y6n9guscWNQdARRXIZMH7nTtJOub
         E3jDNxnacLByrN0+BsK36wGvqVgtHg+bQU3vKe4G8KdFDrYx91K1wjy5BKcpWVMO7EyE
         IQN/re8x2yO//e7qOL6Uiglv6JmYWTzMAt1PIY3RcLKy6BYFUhGPe4WWpIcw55RQZIh8
         NXOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797846823; x=1798451623;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PCIgSRqyKuDyr5wBcOsgE+sgJCpwhRWZUb+PRQqVXgI=;
        b=HWgbSMtXX2zmJdkniTiAXEH2+VXs71n0B5qWGw0n2MQCuQrP0GdLTb59SHM3Aw/ExX
         ef6KGB4q6TUO4BomCD4ul0mPKZ67arOH+B3q7WTKiMjNIsM68EF0x7HQ95YmmAdvUoLM
         dWE/laWG1MqDhNga1PLoq/v2/U7OyXExhCpjPiskL3BL/IqH6Ig6bF5nLCTWoHKg0JzM
         ldKBImUrMGnWSFXUOYtI9ndU335mnDh3OkQNdnb/V0PLeaJqLIY76TCCLpHKYqTXKQ4a
         +B9FXEGl6IZCJ2XrkmKtpUcez+P9R5U586PcXycO9yaVm7zAj7Ip8uv1PA/wD4K4NU6E
         VXHw==
X-Gm-Message-State: AB4q+uGVp3JlDulCkbAMzf0D2RhXOPX2NOdYfZ9O8OaDYYaAsCXf06vV
	axCqWfnpDvcrtwYCq4dZORrhBXXKmtooIJGSLqQPm7lloBAslNAX+3eV
X-Gm-Gg: AZFdTZcBxSjKn2LTameolfNmX5FedvkbeQRsvM3/mIauhIafp0PTP7aQX5qpBC7O7Dm
	bbiAQE1RyGhMRmxU8xwklFJZGbZI/hRUHPKN6cfVsuejWWTk5AtplyJlQz6I0WXfHlAs+k5JqA5
	lc+t849F4yCy+ddqlrIU7JenXACimZoxvQNImadnMoqykKCfiWE4SSoIHzEzeMC8bEouIJKBQiB
	wLFYaWpV3tAp0sg/U4OYcTnVt42ffciwqkkFX21cHZfbF7EjBdSzsdsvauUfwkPB7t3QbyZcw2m
	PwteGFLQhYSqBPsTPP0BXJxT5BtJyCKA4w2oupaOEr1096B3SfY1O3lEDAd9GXtQ+GzTx+yqeQD
	1QP+R7xi1HYzDs13qEFi5H04glSAq6mtumINSNIGcG+Feh6a+CsKns9xKV62c6oT2/E1IahDKOC
	wG+bn1UjQAPiAba+udshBv0ufB0JIqZ1uEfB/vGBsIz2mgmgFzHxAWLlFMxiMMgon7Kxk2uwCqR
	p65NVF7BeQC9jbdUlz+FJn5mwS+Yy1StY3dQrlFm3kmX/Eh1cJFDjZJTKQpYN4IL084MyHW2NX2
	m4S5HYVW0OuIydvVyFDfWoovfh3WWNNl6Wu9Uda23OKNEMUiut9VBJjFwVeNga73ztH0WD3+hkc
	/g3kMf0gE0PXeIENgZADI0Ya05oNO868=
X-Received: by 2002:a05:600c:8b6b:b0:4bd:c706:71c6 with SMTP id 5b1f17b1804b1-4bdc7067967mr16540395e9.7.1797846823392;
        Mon, 21 Dec 2026 01:53:43 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda36873absm181685105e9.0.2026.12.21.01.53.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:53:43 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	Tobias Weber <webertob@mnet-mail.de>
Subject: [PATCH 1/2] hwmon: (nct6683) Report the EC customer ID
Date: Mon, 21 Dec 2026 09:53:40 +0000
Message-ID: <20261221095341.3244348-2-killallthehumans@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221095341.3244348-1-killallthehumans@gmail.com>
References: <20261221095341.3244348-1-killallthehumans@gmail.com>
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

The driver only binds on boards whose EC customer ID it knows. On other
boards it returns -ENODEV without saying why, and on supported boards it
never shows the ID. The ID is only logged when the driver is loaded with
force=1 on a board it does not know, which is not obvious to users who
want to report a new board.

Log the customer ID when the driver refuses to bind, together with a
hint about force=1, and add it to the EC firmware version message. When
the driver is forced to load on a board it does not know, ask the user
to report the board and customer ID if the readings are correct, so the
ID can be added.

Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---
 drivers/hwmon/nct6683.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/hwmon/nct6683.c b/drivers/hwmon/nct6683.c
index 177d2cf97d..6a4336aa97 100644
--- a/drivers/hwmon/nct6683.c
+++ b/drivers/hwmon/nct6683.c
@@ -2079,9 +2079,13 @@ static int nct6683_probe(struct platform_device *pdev)
 	case NCT6683_CUSTOMER_ID_ASROCK11:
 		break;
 	default:
-		if (!force)
+		if (!force) {
+			dev_info(dev, "Unknown customer ID 0x%04x, use force=1 to enable\n",
+				 data->customer_id);
 			return -ENODEV;
+		}
 		dev_warn(dev, "Enabling support for unknown customer ID 0x%04x\n", data->customer_id);
+		dev_warn(dev, "If the readings are correct, please report the board and customer ID to linux-hwmon@vger.kernel.org\n");
 		break;
 	}
 
@@ -2140,11 +2144,11 @@ static int nct6683_probe(struct platform_device *pdev)
 			  nct6683_read(data, NCT6683_REG_BUILD_DAY),
 			  nct6683_read(data, NCT6683_REG_BUILD_YEAR));
 
-	dev_info(dev, "%s EC firmware version %d.%d build %s\n",
+	dev_info(dev, "%s EC firmware version %d.%d build %s, customer ID 0x%04x\n",
 		 nct6683_chip_names[data->kind],
 		 nct6683_read(data, NCT6683_REG_VERSION_HI),
 		 nct6683_read(data, NCT6683_REG_VERSION_LO),
-		 build);
+		 build, data->customer_id);
 
 	if (data->have_fan_ctrl) {
 		err = devm_add_action_or_reset(dev, nct6683_restore_fan_control,
-- 
2.53.0

