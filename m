Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386361;
	b=h2x7BmKsI+0QKAIo+oLD+XV8IyBVMdh7KoXSLROaaSA55BHm/F0H4z3/jUgUtufvEFd2
	 467cTCzUl78jHQxYseYbOAi9ZQ5BtG84mvDiJxn0ToPFvuOdnM3FaTGuoSP/al78lxgmi
	 SKxZ3Zop3i5XSWJNljJXe+UHTvVRLGv3queWpwIT6093eADbIHYJG2uFYOMtr97pRH/ol
	 f/aACozdbdCCV1g096XTV+TL3TB4DndB9i/fjeYQ5+Nz3kAyYYYDnQJPtKrO6ljWIBf1e
	 V3pPsVyaLN4fR8PF+HgYsE3+d9mvKoGs1Zws9asI8o3q29XDQ7/Kx+NJmTK+Xat/Inw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=KOSEBP0fCzQfNKn/X24uasCF7Wju5xe8JTWpBXrfwFM=;
	b=p5tCl9C/LOEwKFK7az358wO7NEWD0KZ7Inom3V7KBMZydetlk+zXyTT5XBtCBH4xLHEj
	 65/seTxQwquk8ImRQJgqPYPd55Lk1fIBrEFUVkGZwOplH88VaGIho+OMmECeOFveu+rvm
	 b84HKjjz4DqOsyUfvQTwm8S90M5iDnb4rMaFctgTv01PrS8iWnoChxqoHmbAf5Uijso0o
	 r04RFQmdqC1+skoLzbi9odXw6jvdE5tLGUq2XzaH03tYF1wRTgk8RK3joiabR+Xk+IPkF
	 jN9jOUNpRt2sTnv2Dtsac+KO8fviKCey5sd46tiCtPSSW8qTgMb+b21xCVovy7+b1Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GL6nzw2G;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EC80606A322
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 01:59:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EC80606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GL6nzw2G
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f03eeda984so9405495ad.2
        for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 17:59:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797386360; x=1797991160; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KOSEBP0fCzQfNKn/X24uasCF7Wju5xe8JTWpBXrfwFM=;
        b=GL6nzw2GnzOQicwkUx0H4gt/ldzV8P8hs9VDouLZRxdl2fR6lJ0LqmyspdateYtMu/
         8Q3p4bx3/EdVJUCms3z9ZfwKVd72FNbvxquTQrTYMmdvoiq5eOYOzrSQqicUhQUIP0jq
         R21qVULH4PuV31p33PzhCgW9LqpM8cqn3f6Nb+ZEfwnwrNpVyjx0oV31aIaPDshjHNpU
         WIjk7zaH/yxOFE1M0Xlct34/Ge+cjHxntGDJBFsbJJCIclWVw3RewhDDotYK4bMoUqzm
         o15HlZdjJFJF6E+33beSmzUlw9R0WgDEWjXPxe58b84P32dJd3+yfC4qxPuf3owj3bFK
         QmOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797386360; x=1797991160;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KOSEBP0fCzQfNKn/X24uasCF7Wju5xe8JTWpBXrfwFM=;
        b=wnAeoJqCRSkzLh1JgLOjtwril8NkRMalg0W9qvqmn1J0mY5DYqykFj9yZCdiUgp1au
         rigZtp/1gepv3Mi4GBhB25fMObw8mxoIhuk4efngjpTVL6mpLoR2Jp+TP3ykSzBglLtT
         J78dE+esjh/QVuimyfemZ5187JvV2+kJd+FcpZP1cv1g9gLJ0pQ8bANiKBdBS1kXbEv7
         dQ/HHTlrpLJELMFDWyogNcARxVbf41Gq6kSP5RuydV0pJfKSoHf9CkDKeLRBe8txIPSV
         PRMouNY7z5vPH3FyHVvb2yg1JGn8asg8Qn6gc6i5etqyra0+Yc3fRAulI9h+KEAAtko6
         uVHg==
X-Gm-Message-State: AB4q+uExahaVwidoHXshG86XMfCN3wAMoZ2McLHImLn9UAz5dtzBhu5I
	rD8vvUMMDlNtTuxCYqEaRPbwacEIh/LLEIcsoDS9zSrNkAUKErnwYO6ASdwdzg==
X-Gm-Gg: AZFdTZdmcJsUtEEFEA8wQmxxBdcypLygknsKkx8rdj1V/QYflk3VTlaYuvzEeU02J3+
	DT30F+Cnedp1s5qZsnA+c/7xIv2QdDQWzDqg4KLyvHIcJAAuTWxsiBLGACKa7oQn0ba44NktqmC
	vuEBVgAyNPRP/iPJ8tKfngLhvTLivKu5GP0v9qSHrlapoDXrki2/rFIN++kvaWX4EBNSb+vkyzZ
	YAhi1lTSllvN+bgnbDmWK5CmTvzTRmX8yb/uj+JnVch3cNIxcOGhAQslvPfyrwMNk0uPwJKGKtd
	uHKPm8xztXCKdQsOKx3zI+T729xxCY3olkGAryzc5/lRSllkfaiX9RdC07n0QUUtBMgQTblR6gh
	Z7U11lFDOIh0uXvs9aiV9NkQdNmlujfqZYjdRbMZkZEhRfEKf21mdGz7Xq5fi1WjqynMzE2NliZ
	3rweqd/207nCOe1wucaBMDSaAyRxVcVbBQSSYCxIgZS75l++eqFNkM8BlHUC/8Po6FK+FKgltDY
	h7k/s1aZ9W8Dd9gEYRHfGc0iP/yMIo1L9CaQs6IPbpiPH5k2JzEY4959lX/H31A0mJaLXYM9U6h
	euikUp8pmgrd/ATOoe48WBjDsnmCVmyHlcRwFWyaERHPx4NCxCnbsznmpY+T5WP+SCye/xK5BNy
	8Jc/Up03pVHkB70OQLJnKecnj3Brbz+ygZeT+yyHCij4fC2e0aDA4uwS49G0piJnyty6l4Ipp27
	+C72Vv1q3mn5lVY8WySswQyxJl8b6eYFI6gqb43IhyS7mgbht/p/BKkdCKlrOredictws5+OvTo
	lhXzdns
X-Received: by 2002:a17:902:ea02:b0:2f0:a586:81d9 with SMTP id d9443c01a7336-2f52132d1e6mr7745685ad.50.1797386360128;
        Tue, 15 Dec 2026 17:59:20 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6ac6sm30760005ad.62.2026.12.15.17.59.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:59:19 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: linux-hwmon@vger.kernel.org
Cc: =?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH] hwmon: (dell-smm) Add Dell Precision M4800 to fan control whitelist
Date: Tue, 15 Dec 2026 17:59:18 -0800
Message-ID: <20261216015918.8878-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The Precision M4800 BIOS (A26) handles the 0x34a3/0x35a3 SMM calls,
which switch the EC between manual and automatic fan control.

Without the whitelist entry, the driver falls back to per-fan
"automatic" state 3, which the EC on this machine rejects with 0xffff:
writing 2 to pwm1_enable fails with -EINVAL. Writing 1 only sets the
maximum fan state, and the EC's automatic control undoes that within a
few seconds.

With the entry, pwm1_enable=1 keeps the fan at the requested pwm value
(pwm1=255 held ~4900 RPM) and pwm1_enable=2 hands control back to the
EC, which then stops the fan again at idle.

Tested on a Precision M4800 with BIOS A26.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/hwmon/dell-smm-hwmon.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/hwmon/dell-smm-hwmon.c b/drivers/hwmon/dell-smm-hwmon.c
index 5b8800522433..07e001c64d0d 100644
--- a/drivers/hwmon/dell-smm-hwmon.c
+++ b/drivers/hwmon/dell-smm-hwmon.c
@@ -1624,6 +1624,14 @@ static const struct dmi_system_id i8k_whitelist_fan_control[] __initconst = {
 		},
 		.driver_data = (void *)&i8k_fan_control_data[I8K_FAN_30A3_31A3],
 	},
+	{
+		.ident = "Dell Precision M4800",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "Precision M4800"),
+		},
+		.driver_data = (void *)&i8k_fan_control_data[I8K_FAN_34A3_35A3],
+	},
 	{
 		.ident = "Dell XPS 13 7390",
 		.matches = {
-- 
2.56.1

