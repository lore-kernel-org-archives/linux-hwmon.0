Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697315;
	b=e8LCRD/nOl+0WAJ0pZZ3z9ekFizVm86IcKvZWgxqdC40cFcgzj9PGEErOrP9OUeB/FkT
	 WpBYB4w3/nVJ7XzAlQqpN1Co++j2pLEituRWKaQWtDpGj6M8OqegXVhaOVe7AkKzQ9qZr
	 ci1pKmiqBffx7TSBTcYj1Fr+QB2wDUEfbho+7jjFoYFBi9pPG7u2okFvhEP1vrsQ/fBAC
	 ordD3erKXY+Y7AD3PYGMAu/I3LMhVK+wXSBMOvoOO70ZdJHB+Q1jWOBqRvC+W4hrmAd8E
	 FqJSi/LRpHJNyifOT6TOys7M/dVy8ARMLsTFqTffSeZEPig2hZpjlWO33Lzs2QGHDyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XF2qu41LKTUmyjf7572cov9s4JPpizpVS/pggKQ51ek=;
	b=RihnEr4gjOeRLeoXUTgERpe2Cw1tBrdKwUnGz4/YIYHn+aXUo6MkG6Jse3MLn3Zf3CZ7
	 jaETf+iUeogWSeq1TChzRtJydsGSh1LkjmtfJ4eGTossY3LmLYlRl74Gnk5bWWPW7bOGg
	 CCStAFEsw4Akr8laHZFbqnYMOv3XTjXdZ/UhxpJjEsbPIwCiQY+qLXCMnlNTk+NkadBc5
	 HRzCMIQlLNCwsEKN8KGx/c+1kcCM9xZyHgfc1vTQSQ53Ykqoa8jDl8nvxZmeZM2Ks7QFD
	 w46igSIbu37/mxGLMSVY0LNuwcvrAncJYGyPEgsAn6helOsxtIjL8cSRpiZx0Qpf3bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phvMO5rq;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ECE5606A32F
	for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 16:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ECE5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phvMO5rq
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-952c36154ceso12107685a.0
        for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 08:21:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797697314; x=1798302114; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XF2qu41LKTUmyjf7572cov9s4JPpizpVS/pggKQ51ek=;
        b=phvMO5rq3SyMEYR+J6HfusKyiCOz/htj79GKhrkPJZ/7mSyvF22368hzMSgKI0Xvb5
         I3ENIdeHlY2YJPebrldcSA4bJ7m8i9GAkw4bO8fh9qk3idU/pIoeCmyaN3Wt9adX3DTs
         8AJ9sQuxYp84o4VzcysRS0dm3mb9O6QwyR8i3H3R9o4DVAusAbS+cq/EizAhHyy9t3rk
         5dRZHqFDz0GS/Jno4GDeLuHEt7WCljVXKvlkFkMUnllxwtQ7yGjU1goiCx/xreHlexu1
         FadDdWFQsi9eHs8Uq5vK32Wc+47+vAHGKiKZtLtAmu92gmhqbmP3/7bA7y9pwq2km+Mc
         UtDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697314; x=1798302114;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XF2qu41LKTUmyjf7572cov9s4JPpizpVS/pggKQ51ek=;
        b=ZNCUDBMqV73rY5xAS7lCbtzBBeCFFA4CQkVD1iGAUJXRP/gnIQ+XTmLFooIxIQ2RLj
         GNNnO1xNu6hxcA7jWJshiiAbmdg4qTu3LnObc3Hd56fAOUZPOlPZvj7gxyoaplnjahw/
         Ed+A6JYhpTYkRzxrY5Oe4UWzerHyfTkUuFIL4PacSARqUGXYfbBY9ZAhnHvWXP+RcTQ4
         1G39H8/lSUSFbrtYMgeZAzH4ItmQnVBQ2mrEsg4fnyOWqdIeQglWU3KJBxmdONDErhUk
         NcSNctFlvLR2EeUSChFsyPOWl3/CyF6dnXjbxybhZKC5gVbY3YcKjj8rg+NmKpXECs3W
         ZcZw==
X-Forwarded-Encrypted: i=1; AL+hErHnTpraxU+vzOUaaNbe3DqdC0jTYlkalOSAL6tz5h5jMK+zt0V5hw5wZNjc0C74fkRsoQddAkCdTZ8tmA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHpTPrxbepERX8W80ODayQLkyumv/2f0fQUjVPJBBt4k86dT5Ry
	9yfvf+lxJ1UG/HqZzg5lMp4TfQda7MkLm/tenZ3KBCSbF1HZ5WQp8+0M
X-Gm-Gg: AZFdTZdNG587dmAw6DGC1VAKWg0C76o4jS9IwSriv2BHDu7COwdlsgmLw5K4G7hH/1O
	zZmtnJa+VxOyVWJVyO+t4gjaiUlsDzSMWHTKV+a5wZHltcErxdwN3i+dfrUh6agqk8SqKsr+/5M
	CmFqPU4v+yV6ov9TKFD76gXblwCGwExiAbj7QnBHDCxP6GknQw5JltnlEHtfvnD+32lXs8B0q0N
	FCst8LucN2DXVl4Lip7x3syY9UNyBROMUh1IqLQbbB6GRRvPTejUFKfCrakNajcRxCSo+6btDer
	b9ZZftC5KiKwBrZlr8X/A6QjfU5TFCL2BAYsR3pTwLzwBOinXwYMrBw3jrT3OhPdOrhgTR4LDdQ
	9lRWXNN/xCdBvAJc4kEvu/4+2JAQ3mt1szp0osjDXyxfLL4CQKoqj2431xwgGIPDMoLP3A1tfJs
	Chu0+QWhPdBkOz9Q4xdug5dl7+Af5aGkDT3l2DoyB5VhSJdlRTstFYd5W3+KsF7M9G49Y5/4YkP
	ueyx+iaquinamyWyP+tKOFYxm9Cv0pWlHHC/XOYCsmkL2aVdlzPZPW9rohyo8TJxSPTT9pC3JR7
	8lfkKQsvr70luzWrObSoprPNmqR3wtIRyfx/5N6NQa1f/fNPBmP3E3DHM2wrVGcLoC0lmTWP37V
	h
X-Received: by 2002:a05:620a:40c7:b0:93f:34b0:4880 with SMTP id af79cd13be357-951dd4bd992mr386884485a.22.1797697313589;
        Sat, 19 Dec 2026 08:21:53 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c091:400::4:1ffe])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350e64sm156636885a.5.2026.12.19.08.21.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:21:53 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>,
	Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	Alistair Francis <alistair@alistair23.me>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 3/3] dt-bindings: regulator: silergy,sy7636a: add #io-channel-cells
Date: Sat, 19 Dec 2026 16:21:02 +0000
Message-ID: <20261219162102.25791-4-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219162102.25791-1-pmazzini@gmail.com>
References: <20261219162102.25791-1-pmazzini@gmail.com>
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

The SY7636A measures the panel temperature, which a display driver
needs to pick its waveforms. Let it reference the sensor as an IIO
channel.

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
For the regulator tree, on top of patch 1.

 .../devicetree/bindings/regulator/silergy,sy7636a.yaml        | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml b/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
index 06164d6191cd..a2e386e74907 100644
--- a/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
+++ b/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
@@ -27,6 +27,9 @@ properties:
   '#thermal-sensor-cells':
     const: 0
 
+  '#io-channel-cells':
+    const: 0
+
   epd-pwr-good-gpios:
     description:
       Specifying the power good GPIOs.
@@ -82,6 +85,7 @@ examples:
         pinctrl-names = "default";
         pinctrl-0 = <&pinctrl_epdpmic>;
         #thermal-sensor-cells = <0>;
+        #io-channel-cells = <0>;
 
         regulators {
           reg_epdpmic: vcom {
-- 
2.53.1

