Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846826;
	b=0Kxfe8REDl+9gK3efcJYvkCSXk7BcE9HpImsxS3euMGCbvJSVhuJsb1I+VA/ah1XZ9T2
	 qCGhs3t+rTY2oDsY3LqsDux710oV+JqpOc7YARgCdlm8kpJolUqYn8gHYx1FaxgyNtKUp
	 W+ur0WHVgxJD17lPRIZ0p6MPfx2icDSmLkYF4v+I74QQ136nlKb+29P4iJO6WhNTK32AN
	 uSAzk5gnRNNOXrsXnqyKNhFKw+IfkdI5REGoXq13VwK76uFil7zj/9R3MQm13Sdc2rAWU
	 +6stiiE4h1jlqRX+T/BRWqi1y8JUWaVdAAi8Gv6oOY7jkJ+qNw78+Gf1czlYE24GyDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gYZRb2HKagLVBi0YoyT9eXvrtgPLS3y2Gx9q+BupPxg=;
	b=zADCt09O32hU81C/prZlpsr3f9/WRmj11KE8UMMFxkR2T6Dvt7Bsw9BVtBOYdk5sS2Lw
	 c4aKTqm0RxvUV+QMXUg0OfGqq5yIFXV2OKcZcyiuo261RY5ck5ZqVCEzN/iC6iy1OeLxT
	 valvts+0SdQxHP/Dai1QAuoy163ErjLPgMsa3gMAOMwuGp6Lb9MKcWMq23nC2lnVvWXFT
	 wF9PGQQgSg3xwJ0yyTAkQ2LEgbSsW1ONbaY28PgEiw0CbrA1ZI78zjNltU9noIzTujtka
	 SzR4m4uxA+zUGLD4WyDYQogmS1CjiVhAxZAcJDHc3ODVZhv3ckHlWcAezoSI0qea1mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LeDZO/UM";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C07D0606A335
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 09:53:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C07D0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LeDZO/UM
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so3035442f8f.0
        for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 01:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797846824; x=1798451624; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gYZRb2HKagLVBi0YoyT9eXvrtgPLS3y2Gx9q+BupPxg=;
        b=LeDZO/UMkRH43gCjUXzhANfjqY5kv4WiXPMh2wMIPWp5JEiT6XRUR1yE3uqBdyZXnl
         CgKGexJlgfYEAw8rajUx5QVrlSGmNSgrfAYGcVy4csmoGWUxEq/hKN8p1P5viROEbBGK
         Fplnj4AVwtJEY8mQDvVWDg938T5ul53i4+fMMub5dewQJoRbJmILfQteYAcgAU9IFPou
         LgaQ4ESYXjtQSOCSU2DreeCBISl6UuCjIlLkyagjYuMylL07s0U/UujwFaJYNIBrlkH6
         7P1Hmg2/h+BQVaK4Gg1Z8JGafsTIF9y4tmfKk6RlkOqOoxraIABCH5zQHgriayIMHprL
         4NRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797846824; x=1798451624;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gYZRb2HKagLVBi0YoyT9eXvrtgPLS3y2Gx9q+BupPxg=;
        b=wbgfyQwNyzjdfzUDe7rquzIMbCNocAfhzcByTPZr07b7mdAbUtqkSX6bq/IuF+91Nf
         LvzgZ5Lyb+87wSAYoQGFcQN0OJZBLZfKyn7jSOU076B9JT1JKy2Wcm7GwkhKaxooKQKw
         ldplFaxTKi9vdWRHcoUppoFlz23s4DBmx9xZbnWs32ac+/h4Bq2UdblYP28QvY+4g9TD
         q33bYYbg0QTAvdWQn7wZobWXkXbo0voKxda8ZuYP97h5SlPEZON+tfItKdEOOah1P3yj
         CwdiP9VfqRzZ/SNaqjAdWDgJmAc3A3Tg9K9TnoJqVzStAd0/pmDuCwsyumJZQZOdTcoi
         FwLA==
X-Gm-Message-State: AB4q+uHqpZq6WjRumBNozpTTDyjZaGA0NpzpjE1+PvSQ1Uy8BEI/a8wR
	UoGV4ZttWIkOT4hN8LownMaRriT0Ohu+ZBgtmxl53ri8pZP9TQ4IUaU6HMbzCmLv
X-Gm-Gg: AZFdTZfNFNpEQovfP/tRU13N9p9NGR1Kjb6Rd1NPv53xnpaplcMpH/HMM+c5E76RSUQ
	N1tLxHXKZjJBE1nzQ7INBQIraPKxqVUjcf7FWAug5iVWCzOqmPyYoZdOf5Vt5WM/76e1DcexVlv
	4W+Eg/etw1DKZJge6GyN6u/AiJ/a+eWpFu8UxQ2MlP1FjcANBV86L/06f0TZyVn4AcqV5NBhMrx
	7eEUOHf3VU/pzeYmzf5qUkjCsgtOpGFR/HBfchOFWzYWJgxEFXZklnu9wrQGR09Z+wKXUS9jisg
	tStCbXx9e9tqDL1ECrzmcBpVMdEiQAMQe20Agiwp0UN68tC5/qroaXFp4HVMYLSRWrZUX1rUObf
	bJyJ5yLHU2xwLKLqXwptfsahA9W6ZTlNU7YT6ni8/ipwHbBgpPlF9lktWpuKeDbW8D07v73GYGh
	ZPxKUF9Dlf8VNMz5BOo6Hx0mR6DKqdEwYbJVfFEo0FopTrk6k09flTz1/nGIlpFzqPW77DtcqZu
	0y7myme88h8vaZ82EOyNTVpireLfsi7U8Khjc/tyQnqaIH7PJYKm3IY+QRjtN7HWur+Y9PrDb8v
	APkNU6UNxYbwPfGLU9vj6MeFk57MnfEsgs0XH0e5iTghVYth0YfqwdlGp5i4Qq6jaCFV1skhNlT
	TuYWaND5skg8NXUCmcoXChbdf1a+XoiU=
X-Received: by 2002:a05:600c:800e:b0:4bd:c5c0:bd4d with SMTP id 5b1f17b1804b1-4bdc5c0be47mr18206685e9.12.1797846824046;
        Mon, 21 Dec 2026 01:53:44 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda36873absm181685105e9.0.2026.12.21.01.53.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:53:43 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	Tobias Weber <webertob@mnet-mail.de>
Subject: [PATCH 2/2] hwmon: (nct6683) Add customer IDs for more boards
Date: Mon, 21 Dec 2026 09:53:41 +0000
Message-ID: <20261221095341.3244348-3-killallthehumans@gmail.com>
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

Add the EC customer IDs of the following boards, which the driver does
not know, so it only binds on them with force=1:

  Board                      Chip      Customer ID
  ASRock X670E Steel Legend  NCT6686D  0x1632

With force=1 the board owners report that the temperature, fan and
voltage readings look correct. Add the customer IDs so the driver binds
without force=1.

Tested-by: Alvi A <justforisenk@live.com> # ASRock X670E Steel Legend
Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---
 drivers/hwmon/nct6683.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/hwmon/nct6683.c b/drivers/hwmon/nct6683.c
index 6a4336aa97..2568627fad 100644
--- a/drivers/hwmon/nct6683.c
+++ b/drivers/hwmon/nct6683.c
@@ -225,6 +225,7 @@ superio_exit(int ioreg)
 #define NCT6683_CUSTOMER_ID_ASROCK9	0x165f
 #define NCT6683_CUSTOMER_ID_ASROCK10	0x161f
 #define NCT6683_CUSTOMER_ID_ASROCK11	0x1655
+#define NCT6683_CUSTOMER_ID_ASROCK12	0x1632
 
 #define NCT6683_REG_BUILD_YEAR		0x604
 #define NCT6683_REG_BUILD_MONTH		0x605
@@ -2077,6 +2078,7 @@ static int nct6683_probe(struct platform_device *pdev)
 	case NCT6683_CUSTOMER_ID_ASROCK9:
 	case NCT6683_CUSTOMER_ID_ASROCK10:
 	case NCT6683_CUSTOMER_ID_ASROCK11:
+	case NCT6683_CUSTOMER_ID_ASROCK12:
 		break;
 	default:
 		if (!force) {
-- 
2.53.0

