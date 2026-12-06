Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575053;
	b=PnhT5iSjjpbrZ9n1NTrDEK552AFaJKc0TSfWeoI7H7qkJ04pY4gQzBCroXGIsaV0T+uv
	 5ThD+nW+7/Dooa60cHQMeh1VGlPkCsXGCsmnt1vx2HKRHME49hErKHgE2N8+BogMh/Y2K
	 lCONlhIOinQuUahPeweLvAnChkWCS5JA9NkZ5DusE9Kwk2aiIIcmZcyZjFi5Nw2zV4fFV
	 glN03ypXQCdAJvShuYbtWYWcJ2ioF9LoushwnLLQZlVQmRiDLoBj5Lm9MdDPI3mQ9hwM9
	 +x2qMUYlbesz/HqZZT+a9okHq856c7naYv5TNBfnKr5tbXQi5GXfzkB4Xv72hcoIPZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wSw2/MlUhFiMxcwHoh8LQES4+/9h+ZXlKRLV177DdM8=;
	b=O/TmHioCVc7l2N3Vy94pm1IGEkrTPnObWR3JTHR7uNWjFekl3QDhnliT2loDhipC8AP1
	 xoCPx9G2YHrxrBcRQS6jopgIVAeOnbgOsw38FqyM0O4SOkxpO8gxM6i3o1bDFsTPHykAJ
	 BCiF2ypyDjsdctR/eslKy9NQRAgSZkhaCG9i8gZBSZ8YMNTzAjSvxbmN6pb2ppk8xhCXU
	 RYeY8C03jvl/2Enqp054vmEf5aOvRN7RQ1SKpm/CEhZ5BCp71UAzN+RirEmbUrwZbwbUo
	 IB51afyWdX6f1lcUjn7waQUOFWYD0+TMk+Xc+3ZdYRNmZoQ2Wq3iNHmnBS/pHJfiBzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sBphwko/";
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56CBB606A321
	for <linux-hwmon@vger.kernel.org>; Sun,  6 Dec 2026 16:37:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56CBB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBphwko/
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5198302d38so422409766b.0
        for <linux-hwmon@vger.kernel.org>; Sun, 06 Dec 2026 08:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575052; x=1797179852; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wSw2/MlUhFiMxcwHoh8LQES4+/9h+ZXlKRLV177DdM8=;
        b=sBphwko/1fyGWm2zbMjrpAZsTDjglV5Nv2KbXIsOJVEA/CVC4oaDWBXgS6pqKKkFob
         nKiSe7Oha9C/iGn+S7gqX/DDVuVS4QCFz66SNowpwJYqLd+A7AtQBKiMdmwopx1rOOMJ
         uqzttDf0Zv6zRyMX1B3ku7g/i6Nj/mf3BO5EZYSNEl7+HzaVgbO1RI4g4CHt5VATsE4r
         HYOHAUDurx9bNwN/M6YEPJXTOOkBp1OTWAs7DbnZsvQ7dzPFPg/2F12YMEUjS3nVwqtw
         Kn01dLMJF/IcCJucF07NGLpeDXDGIbXOzrsP6qtY0uEXiVPXSOkZNfNKjfNY7ZTNhQ4S
         Kh5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575052; x=1797179852;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wSw2/MlUhFiMxcwHoh8LQES4+/9h+ZXlKRLV177DdM8=;
        b=lFK8MK8aKNr+QsBbU2O9S9Dd7klhd/ZeaOC5EXlJick9nfm/saBmVvbZfas7upBEkW
         ccQ8nkDggw2b94qfFBhtK7obxeVFg5porPAmr8YBOoQOAYkeMS33qXBJNb03F10py1RA
         FNWipzJp9rZEZoH8GBxBnzdhCL0v90noSeGi7uiDiTQgXa+up7YadPw76zm7sBRFbtZH
         dPt6I+pcOYE2ckcWnNgc+/SGj85A19s2S/bLPnyWiuGIAidUMVgj88pPrfCCVxKXfs60
         WRaZ8sAxpco/2O++xsD1xC/R9JpOjfDiQ1IFM9JAeH2b8wUcE8fzMBGokgv2tfEr+vtM
         rlWw==
X-Gm-Message-State: APuU4Z/e7DgM/24YaOl8OVIJ+DnmZ3rijsoLDN0+uSWiKi4TtI+mWQCA
	j5uyP6XSn0y/BTiyIgjqviIer1f7ilEcBoy4/yrm7g2Bq/6IEDxh3g9yXc5ZeAXR
X-Gm-Gg: AZFdTZcaU+EO8YMgzzOgm5YgwirARylhDMAYuWWfEkl44rlkMz3Me32U3qig18ZMkx2
	oq585fJYhgmdGETl4LdopqTputrs7XRUWBFfg0cCBGzqEAnO1eJJaUW4W6bJLskkxJZPF0C8saS
	ZOZF3d+Lh+GmxkmOQ0pQHqmnn97FB1HkOT8SH0IU+k/0wBbSvlRm7rLp7D+LoZkqBMLq2e0zOx0
	HJ2U7fHIl4YlSFbWiBN81URcCIytC2Y/rTj2i7WUqRkcLyn+l5ZbNaYdbLVmEAKl7cApE1YjT5U
	m59Xl9eBULopRIRI2GUzwTZfO+eUlbSahPCcl3Z02vlhQPMYNjvoLRFYocLD86c1g8qUohEwHxE
	EP2bPIPxQaCnZgZdx8X2XvoiuZ+p1a8cwvo85oDZnU3aNfycn2O32AuBLYwfPOyGnKt4hUQwWW2
	59Ah6aTvBGy7a4CviHdXgVGArMQop/oVgLfLaDU5d8iYRaPgPbzW+RB8WQsF4XljwRBnfwxNV6T
	OZYWNy9rqFzNhJCUcErkxpo75IoGfbYnlKrsIydkPnXmuW/W1Sb0GMY7uQPKO33mu+tmxPgWnUW
	UsZ/oUddQ/+EDVc8G65ml/OmdPJ1t223/SXoEpcmb6N1rVCu/8WJ+pRh+gBybrC4wX3lL8M0HWp
	N2M9xfChOcdo=
X-Received: by 2002:a17:907:969f:b0:c51:982e:28bf with SMTP id a640c23a62f3a-c5262667217mr562753666b.40.1796575051646;
        Sun, 06 Dec 2026 08:37:31 -0800 (PST)
Received: from fedora.tux.internal (85.191.71.118.dynamic.dhcp.aura-net.dk. [85.191.71.118])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2baac1sm351042866b.1.2026.12.06.08.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:37:31 -0800 (PST)
From: Bruno Thomsen <bruno.thomsen@gmail.com>
To: linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bruno Thomsen <bruno.thomsen@gmail.com>
Subject: [PATCH v3 2/2] hwmon: (tmp401) add channel label support
Date: Sun,  6 Dec 2026 17:37:17 +0100
Message-ID: <20261206163717.13924-2-bruno.thomsen@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206163717.13924-1-bruno.thomsen@gmail.com>
References: <20261206163717.13924-1-bruno.thomsen@gmail.com>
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

Read the optional per-channel label from the device tree and expose it
through tempX_label, so user space can select a temperature sensor by
the name the board gives it instead of hardcoding a sysfs index.

The channel index comes from the child node reg property. Reject a reg
value that the detected chip does not implement, since only TMP432 has
a second remote channel; accepting it would add a tempX_label with no
matching tempX_input.

This mirrors what lm90 already does.

Signed-off-by: Bruno Thomsen <bruno.thomsen@gmail.com>
Reviewed-by: Guenter Roeck <linux@roeck-us.net>
---
Changes in v3:
- Add Reviewed-by from Guenter.

Changes in v2:
- Fix continuation-line alignment in tmp401_read_string() reported by
  checkpatch --strict.
- Expand commit message: the channel index comes from the child node
  reg property, and a reg value the detected chip does not implement is
  rejected so no tempX_label is created without a tempX_input.
- Skip child nodes not named "channel", as lm90 and tmp421 do.
---
 drivers/hwmon/tmp401.c | 36 ++++++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/drivers/hwmon/tmp401.c b/drivers/hwmon/tmp401.c
index 2fceeacdc88c..7b645d982c9a 100644
--- a/drivers/hwmon/tmp401.c
+++ b/drivers/hwmon/tmp401.c
@@ -117,6 +117,7 @@ struct tmp401_data {
 	struct hwmon_channel_info temp_info;
 	const struct hwmon_channel_info *info[3];
 	struct hwmon_chip_info chip;
+	const char *channel_label[4];
 };
 
 /* regmap */
@@ -467,6 +468,16 @@ static int tmp401_read(struct device *dev, enum hwmon_sensor_types type,
 	}
 }
 
+static int tmp401_read_string(struct device *dev, enum hwmon_sensor_types type,
+			      u32 attr, int channel, const char **str)
+{
+	struct tmp401_data *data = dev_get_drvdata(dev);
+
+	*str = data->channel_label[channel];
+
+	return 0;
+}
+
 static int tmp401_write(struct device *dev, enum hwmon_sensor_types type,
 			u32 attr, int channel, long val)
 {
@@ -502,6 +513,7 @@ static umode_t tmp401_is_visible(const void *data, enum hwmon_sensor_types type,
 		case hwmon_temp_fault:
 		case hwmon_temp_lowest:
 		case hwmon_temp_highest:
+		case hwmon_temp_label:
 			return 0444;
 		case hwmon_temp_min:
 		case hwmon_temp_max:
@@ -521,6 +533,7 @@ static umode_t tmp401_is_visible(const void *data, enum hwmon_sensor_types type,
 static const struct hwmon_ops tmp401_ops = {
 	.is_visible = tmp401_is_visible,
 	.read = tmp401_read,
+	.read_string = tmp401_read_string,
 	.write = tmp401_write,
 };
 
@@ -531,6 +544,7 @@ static int tmp401_init_client(struct tmp401_data *data)
 	struct regmap *regmap = data->regmap;
 	u32 config, config_orig;
 	int ret;
+	u32 ch;
 	u32 val = 0;
 	s32 nfactor = 0;
 
@@ -590,6 +604,28 @@ static int tmp401_init_client(struct tmp401_data *data)
 			return ret;
 	}
 
+	for_each_child_of_node_scoped(data->client->dev.of_node, child) {
+		if (!of_node_name_eq(child, "channel"))
+			continue;
+		ret = of_property_read_u32(child, "reg", &ch);
+		if (ret) {
+			dev_err(&data->client->dev, "missing reg property of %pOFn\n", child);
+			return ret;
+		}
+		if (ch >= ARRAY_SIZE(data->temp_channel_config) ||
+		    !data->temp_channel_config[ch]) {
+			dev_err(&data->client->dev, "invalid reg %u of %pOFn\n", ch, child);
+			return -EINVAL;
+		}
+		ret = of_property_read_string(child, "label", &data->channel_label[ch]);
+		if (ret == -ENODATA || ret == -EILSEQ) {
+			dev_err(&data->client->dev, "invalid label property in %pOFn\n", child);
+			return ret;
+		}
+		if (data->channel_label[ch])
+			data->temp_channel_config[ch] |= HWMON_T_LABEL;
+	}
+
 	return 0;
 }
 
-- 
2.53.0

