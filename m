Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607773;
	b=wkt15gtxMp9jAVrznxabl36lo/efFYcEcGQow7TkyKRzMUXKDHUDBQwiF3nkkx/3ilx0
	 MFfUq2X2nNOMRfxZVxIlZt0D0PZcc5oGPMExnClN6VHgPtWdEygD9AGOYLDWojiYj6F1W
	 vSOxqu4kue+k5WnE5jt2BK9PgYXtESSXcUrdGEkPz54FK2VJhpGz7cRxSdjdLwXh0p341
	 krHSavkWKpUU1oRBUW8+NTeeSkUkkX14DdR+9WqzdC+7Y6Kb6TvIPOMYHNAKroiU7Qntu
	 8s4390F+VFd9ywMGkF8QP6FHRkzr1ssIfNFGL+hz2btDd928AnMryz3vBMOQaJHH6eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=D6pvdSQNfIk/20hZaP51HwIQjktDqK/431s+SeohvLM=;
	b=DthTZcQhH1eQhMlDqzHdRdjQRWBxuM4PZeyB92pU2zqwmDCynaSYUjHg6W1UUl6uCUGK
	 O+ic16V9MDXkreViAND8B6X0WphvM0gziDf2lMMMQe0jEyNuV9keDXZ37tE/KlNXpC9k5
	 R0geVbMLCEWYdof31D/LLBLEZKYGUOVxYdwtmWSKfHr4X95HsAsPlEDlHh2CDnnnkGGSo
	 KzDCe52ywAXStU/vNqEjxcw2RZXI1rNihHbTsUZ4w+GDgKOnsFMz8wyGLMl25L7soRAYZ
	 JZ2NP24X1Qwzr9GkP/iDqWhAFdER/zFOXMbIIBnEvMIaGL8tFvmtispDP1goPihL9/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QC7h9sji;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F8B606A682
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 15:29:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00F8B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QC7h9sji
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1589553f8f.0
        for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 07:29:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797607769; x=1798212569; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D6pvdSQNfIk/20hZaP51HwIQjktDqK/431s+SeohvLM=;
        b=QC7h9sjiPzTxr+7J5e9kHpPoAxS5ZsBCpGhzGgNgV1mhmAJH0rU6Z7tTeHp6RCooPv
         6k0v3iyx7eukjBpUwM6VdY01SzhXHMzZICvX3GaMRvqvZCJ/AaODGDMBb38tFu8x0nLi
         lOQcf3qzMlIVjCIYD7tuAQjNGn+3l5by0yDMnbQpeNKOYF/wk5KskPJwrJkszRBgJffR
         unxP8FN2kht+Cuk884QrE8MYSmnWUSX5dBMDQh/V3PkhVjES6O1GJ4RckLbR0iQB0IRD
         +DJxKftp54Mgzah0StDcFnq4h4NglNpoPPyDvEv8N1rfj7jbOO0JMkSLnvOlHsRC7gW5
         5D3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607769; x=1798212569;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D6pvdSQNfIk/20hZaP51HwIQjktDqK/431s+SeohvLM=;
        b=nwB9d8gzTDHCpGeR5BIcIFHdmL6L56DGVpPcRuRZA/WUlEY3YrsXjK4TZn2/IC9L7T
         DIrmJX/AHwwDydQxK868BpBFM3hQuuqmbWVv0o/onPpnYMypnKYk8ilkLc/VGj68VxEr
         e+1B1lWovB7wBVjVCjSgaEvcBQc0R/dtVmGFdbegVG0bZB2pSR7zda2SMr/dgu3r63N9
         zGqYmuydjP8mwxiUaSHY6QM6LVKrckeWYzIq14hpwcjOmvOZXKTGnWE8uDTyxCMP8iDs
         awPwfehKJ0wO68iiVq6Lj0qLnQ3YQl0NJDktNMnQu7fLIzD++69oM97Z35+a/VCWjYCE
         ZAQA==
X-Forwarded-Encrypted: i=1; AL+hErHGBb5XOqYhVIrY3dX6L/ulCVIJO4VvpyxfZJtqHL0o3op0vASGxmy9g+2GQfv89i4gdWzVGu6PdYpnSQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFx8qCuYD9aO0oq11U65Hps2Yn70BtPTAEgSjlIEoUvLySvlE0x
	OAFbgXv+IvI6CnWp92ObK/aBMU7kZNZcBGIYUxMTtxW8Dru1ZoKC55XeFdnYPt4hLqw=
X-Gm-Gg: AZFdTZc8wA4Ph9j0Kq60vlgMr8N5isi4zF8nd7IRFwIWGpmbfwNUN6H335e3nDO+ugR
	g+DgOuYvvMC1Q0+6dnBf1CXBOGtkuac+kpRQM8V9pr9Wr2PvoHFiVuK70jltryVkrjK9R82SBUr
	d1P95sRzFJGxnoYeeBO1GcMIwq3VL44TUHSD4kKJLHzM8ib7KNZFjFr7e/2hcKe5Gvy0SQ6oHjE
	WONFRFwZsQspRuWUVCg3g93cQFQDJYCBgm25qhXr1r+GDdME32aGPFQCwBdJv24kc5MeQrG5Yt5
	5un+X4PNprWwiMRk2i9DKIvZVa3JrqAmgkqGoNrqI63DxQ4Mjb+TxChJzRQI7MdjJscrkzGXpmj
	6XOCE/r+OyppUye6KSy3lmWzhcUWdsdAyVjBk0nre66mP2WAAx5Lfbhup+cYazn1SvpSfb/yk2r
	GwQH8suiPB3oFWYQLjT6sdswfTojunXZys4SfA8MLQZrCAyE4aPYQybaW+V/NlrXBnEUF3qmHEp
	Cp5q4XSZvDwhPv7/133iY+ToIDIklYjhsACFmoCCEIlO/xoH0TzW6yOaZlXeX+rzbica8d8stqp
	ml2lS+74163KhAjFIyP1+CXVRnxgJELcVcS8kpcaAD4i/24aJCI3Tg2mW5pGmLQHVMinFnHQ/TZ
	bllN7HYGxcIRI2B9Jas6qu/v7gDvAuaRhFSBLU9U=
X-Received: by 2002:a05:6000:22ca:b0:4d7:a608:3795 with SMTP id ffacd0b85a97d-4ec1ebdfc8cmr10116984f8f.23.1797607769353;
        Fri, 18 Dec 2026 07:29:29 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm19540907f8f.41.2026.12.18.07.29.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:29:28 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Wensheng Wang <wenswang@yeah.net>,
	linux-hwmon@vger.kernel.org
Subject: [PATCH 09/20] hwmon: (pmbus/mp29502) Drop unused assignment of i2c_device_id driver data
Date: Fri, 18 Dec 2026 16:28:05 +0100
Message-ID:  <c66a6e006271d1ab16f5813fa70a7ad30b0dd8d8.1797606280.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797606280.git.u.kleine-koenig@baylibre.com>
References: <cover.1797606280.git.u.kleine-koenig@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=766; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=i+03LKTcmU3fA188jaMEEbq/zpUmHhyMBUQNfW1mAoQ=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrJVEe4j/BH8KVhmrvMzKOV6IXfOTEYs8NGGNYH 5QFGj83fG2JATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayVRHgAKCRCPgPtYfRL+ TjizCACl25qz5re/3pAH5Bd8/LLJmcrj4ZDuvzDpwBrnxTnrG8/nrvi2JhYTNOWRI3Aa+ynvCq4 Smpu51MYWEQqaD9ZPyUmGGL0xJ1yOZqXyVcGGBozAfO7bvlfAGqzc6uwEVgJURcRSntae1SE4Nv Jx5+UnHzSBywlAdGRefSsKKmqRJBRCMbYgMYgI+1kpcpm6KZMmrICdPScvILsqUvphGbo3Q+Bdg qqHx3Cc5Hp+I+5b+mtzUKZXEkoyYUqoeScejqMlUGeOahy0cn1xSEnCY8mETFnI9KwEANFEhfH3 h2udp5eHoAHENfWA+tcMtZBs/Hi+u+6h6df0Z1XGOyO04mUo
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

The driver explicitly sets the .driver_data member of struct
i2c_device_id to zero without relying on that value. Drop this unused
assignment.

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/hwmon/pmbus/mp29502.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hwmon/pmbus/mp29502.c b/drivers/hwmon/pmbus/mp29502.c
index 2fc89164949d..063d1376f329 100644
--- a/drivers/hwmon/pmbus/mp29502.c
+++ b/drivers/hwmon/pmbus/mp29502.c
@@ -641,7 +641,7 @@ static int mp29502_probe(struct i2c_client *client)
 }
 
 static const struct i2c_device_id mp29502_id[] = {
-	{ .name = "mp29502", .driver_data = 0 },
+	{ .name = "mp29502" },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, mp29502_id);
-- 
2.53.0

