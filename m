Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577320;
	b=kXrkSydy+5ZW+qBZ5RS4YyXgjknGnFZXBwudR6jwxhJ4FZVjhQuHeG1guiQqluGsA547
	 dS3Wg+mZKiFjkG+MkNMY7NigNXHnjN9jFbO0f4dCMakR3vFQ79pxLtHrxsVyZUO0wP2Z9
	 8PPC2FuAZ10oIqO+db6X3fyKYY9JqXkHMgStjlThVWNYFl0r8m9lBR8/ug02bs+Fkcsvm
	 jh8hvSgaGr/GxeB9dIWZIs7JHKgIk/VvTHPEPGLX606S940ubTM2YmvFeCBLH58Xrlpqr
	 K6zjr7VZ+2GUvDOU0V74pS3qzd8xjWFPUV9unvY4ED4r/SXI4Xp4IYHJeofvMhG3w/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=1dz4DkyMMYzaUOaGQgfmQYnbdsG+vXDGcfDdVm8gtvo=;
	b=rNZWmlDJBlhjjpmb0Q29NONWG3l75pqGdXNxayRLced+z73KNJ15ZoX12JrAIbL31MGN
	 fuBfKD13Fx+YMMmnjWhXj8BMzGVj7UliS1GZk1x8Y7vn33Fr/xpZcXvh7bZGiQgoYVm8Y
	 EqcfgSLAZWsSj2KqSpqmm3KSyQrEIw1xRr+2B8/vg4n5KjPdV1CykQBBI3nkPD28ewVfo
	 Gmrd4N3T5DjN3RIWF6jR7S3T6etEydQFkODHzBc10pYyAQQGZcjlhgzIZfLSfVZTPSWxs
	 L9Iz7VRGyF3Rkz3L84VzxOrpRsAc86W0VhWT3HsOZZKuScBoMEjHRWWwqktRmSqnbtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--akorn.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hx7vOfCX;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4812606A334
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 07:01:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4812606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--akorn.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hx7vOfCX
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so1469275a91.3
        for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 23:01:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797577319; x=1798182119; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1dz4DkyMMYzaUOaGQgfmQYnbdsG+vXDGcfDdVm8gtvo=;
        b=hx7vOfCXNSC8A1/6PB8czBqaQSL72XaXbUQslTT7b8u2W7k1oQqA4ZgTYb2AeByZmr
         JzXdpqNxv8lOXzD+pxAUW8W3OVvobxqPaVbS4nP6bc3gkdOWgq0YKVF4e8SqyWHfEtiG
         tVGEjgAamV3U6NvsV0dW65VZl6gIujFR4hc6lGxHardnUotVEMTtW/QNYrdzFFNjlqeS
         wdRpxgXNMLxCDJnFNZjVvfVRRJ+/j+YPqzkUZY27Liaf71zynebl/xs5tBmwZYawnHuk
         Z2PEiQWPLb/kBiXKQZYw4WTSOhGNTN/4EMCKVu73x2QIM3lctwDflernUcHE6rcweIZs
         yVAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577319; x=1798182119;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1dz4DkyMMYzaUOaGQgfmQYnbdsG+vXDGcfDdVm8gtvo=;
        b=nNtneoWigKn4LUCOACGgngaulAWbAPLdB0I4wPCYGgpbAQg1DzVRIKRyrJmoGG2K/u
         Rpj81dSlIcsT4AkF7GRUoOHwMh8SBspMHTZv1rOOlcsRD0LP+tgiQ1xUy7bpKYkLYmGf
         ZI7eSHvIErKbMN4pqOZn3ZRoYHQSCxRNalSlIjqBAPcBOZoRY0U04bq5sQ7gOSKktQrB
         dWjQPLsy4PanbEHXiRRxM1TfC069Tfe3at0S0MVSWbT3udRSmstmsshqKFhLkfzyI7Qn
         o/l/lODidVmaF0v615iVE/WmtTB6kQYHP+Ipr293PZo5emWDkL6u7/cYhJpv5byNiVDM
         AwXw==
X-Forwarded-Encrypted: i=1; AL+hErEyISECrXokgYurPQ/9ao/Uu0bsguJkg3RHn0rJCsCsJyWT4Ba4CQeQ9EJCm88TUNwNSE3pFKtLwfrTWw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF4Q5j5gwwi6mzTL915R/dgOPYIrSTeA7xnPLhCwF/tIFnNW35E
	haCbPTK6OuKID87pZrdHUemoZMnL5hqhpMiAINu1WJUeziuAYgLeulp3j6QZ0+05UCDzopj0MGj
	71Q==
X-Received: from pgbfy18.prod.google.com ([2002:a05:6a02:2a92:b0:ce4:2d4:947f])
 (user=akorn job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4e87:b0:3b8:bc19:ba83
 with SMTP id 98e67ed59e1d1-3b9701f9516mr3369430a91.14.1797577318900; Thu, 17
 Dec 2026 23:01:58 -0800 (PST)
Date: Fri, 18 Dec 2026 07:01:47 +0000
In-Reply-To: <cover.1797575971.git.akorn@google.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797575971.git.akorn@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <fbd3d48844a950cc4bc064212577a86b45c9962f.1797575971.git.akorn@google.com>
Subject: [PATCH 1/3] hwmon: (max20826) Mark pages as virtual in direct
 addressing mode
From: Arthur Korn <akorn@google.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: "=?UTF-8?q?Nuno=20S=C3=A1?=" <nuno.sa@analog.com>, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Arthur Korn <akorn@google.com>
Content-Type: text/plain; charset="UTF-8"

In direct addressing mode (when st->client_b is populated), max20826
addresses Rail B via a separate I2C client and does not use PMBUS_PAGE.
However, max20826_setup() sets info->pages to 2 without marking the
pages with PMBUS_PAGE_VIRTUAL, relying on its own I2C callbacks to
avoid pmbus_set_page().

Mark the configured pages with PMBUS_PAGE_VIRTUAL when st->client_b is
set so direct calls to pmbus_set_page() from pmbus_core do not issue
unsupported PMBUS_PAGE writes in direct mode.

This patch and commit message were drafted with assistance from Gemini.

Signed-off-by: Arthur Korn <akorn@google.com>
---
 drivers/hwmon/pmbus/max20826.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/hwmon/pmbus/max20826.c b/drivers/hwmon/pmbus/max20826.c
index 47ec2be2f..780685646 100644
--- a/drivers/hwmon/pmbus/max20826.c
+++ b/drivers/hwmon/pmbus/max20826.c
@@ -784,6 +784,9 @@ static int max20826_setup(struct max20826 *st)
 	if (ret < 0)
 		return ret;
 
+	if (st->client_b)
+		info->func[RAIL_A] |= PMBUS_PAGE_VIRTUAL;
+
 	ret = max20826_set_vout_interface(st, st->client, RAIL_A);
 	if (ret < 0)
 		return ret;
@@ -835,6 +838,9 @@ static int max20826_setup(struct max20826 *st)
 				     PMBUS_HAVE_STATUS_INPUT | PMBUS_HAVE_PIN | PMBUS_HAVE_POUT |
 				     PMBUS_PHASE_VIRTUAL;
 
+		if (st->client_b)
+			info->func[RAIL_B] |= PMBUS_PAGE_VIRTUAL;
+
 		if (IS_ENABLED(CONFIG_SENSORS_MAX20826_REGULATOR))
 			info->num_regulators = 2;
 
-- 
2.98.0.rc1.299.g237ac43ce3-goog

