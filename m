Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840291;
	b=Z616Z3lUJGleF7gs4i/Tixwjrl+Bn9jJcsR+FGBWS22byTPuNNBQd/1HC6shRoWvFS+4
	 RhYlB1Cs/kXb5+WUSCnsczm2LA9I9Igvhjjx8aEquHRfneyp85JQTSnDVtTTUIMXzTvXK
	 CA5CFd2I3JF2eqviFj+ZR1aljlQS1D8Zs/SVWSczMada91A6wdCW+LtrWd1Bm5M6fHVe/
	 vcVTN0AsUr7EawYhAzKxwLUltT9+A8uANQth+VFUW0NhdwrLzluBahii5Szg2wg7L44uF
	 Rr3BiCEAUlUkT889Hge7ntRTHo/DEL9TsOrymsIvFWCyI1CWBdJNBGxBKuw5pRRXfiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Cc;
	bh=ACYmiYPk9KA8qAKG4U0x9oJPCV7DGbMvYr3yvMxiya8=;
	b=sGqiz/E1ncpHfyyZLbQTbbxkJzxzpboBNQ66gir3SEv/SbyGsp1WTzzsEoRVMbJnEs7V
	 GLCjG2MQWfuEoFSYMjqjq+Do6ACiWhUcYOZehFF0cqBhHPURJ72zlVPABGguvBMvdfrps
	 88Kb5WP06HOzGDwNKOMQ1ABmoyMJJfwQH5jnwuIRO+Vuy5FhZaqzFogyfGACkDZATUETw
	 Gc0BEN6b1Jp6B8jVPfPMfW6Q5Do3i4TkX5zBzkCC90XC9wdFXAGO9LS4we96BqAJApRTp
	 r4pTsxEatMnTeVxPcqV7SpcRLFRRupp/JFBxRmvtCqpW+AJDtCwZKr7LavLwIxuf6hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ps5hl0cm;
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD9D606A31A
	for <linux-hwmon@vger.kernel.org>; Wed,  9 Dec 2026 18:18:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FD9D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ps5hl0cm
Received: by mail-pj2-f0.google.com with SMTP id 98e67ed59e1d1-3b094d5f1b4so257138a91.0
        for <linux-hwmon@vger.kernel.org>; Wed, 09 Dec 2026 10:18:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796840290; x=1797445090; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ACYmiYPk9KA8qAKG4U0x9oJPCV7DGbMvYr3yvMxiya8=;
        b=Ps5hl0cmWWrZaYLLl5fJIf8TOg4cEVy1sPKmgKTXuzgTHXhZsC8djSJ9YC/O4iVeZA
         DtaZX32gqNwQgHSH/0nmeTvvKdEW7pMUmTapdOgYpe4veXIn6SEAWz6A7/xhm+rfOMZg
         z4IbRVA/eDt8sN1hhvKZKAXe2LJPzYfKVX0WxLQtc5+qy9fF9m058zFc6zOiUltCxiQK
         pz0RhhjV8lpYu3G9E25sCN/Bj8reYtVPBQjExO5/j5+xczSGuPlxX7OmG7XUPoxPF4di
         FKqyrzcXqJlUdxuSCbwO40ZqWmQnjpHoBpIk413JaO7NMqGhngYntqd2dzrX8IOBBTV6
         jMYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840290; x=1797445090;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:subject:date:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ACYmiYPk9KA8qAKG4U0x9oJPCV7DGbMvYr3yvMxiya8=;
        b=VDPae4CNwJqfVmYFmBhnjeKdDagA3ueQME86aprCDZnUfRO84sUCU1NvBhJ+8Xx92Q
         s4SjJEfvJZ7JPiiBSCmZncAEKhj3K5kvR2FnPKnCXys09gFNp7mWj7A3KRtkmpGl+Oyo
         l44FSbqQiWVz/v2dMxQ3X2MccLxn3av6Uu3+ta3U40uReDfwwAP5W+LV5qIKwts+XYvL
         UIiqij1E/hkQoaN7oazLFX7F6ZxzQLrYbY7hKc7xD/hn+X6uaSJ4F/Pav/EWVgK086eC
         rn48eB2DL4m2OIZS1aLPvcn098cwZf/TNEk2b1Houpvv3kKGUr24YNeZnqmWsiZMf/Tf
         iGhw==
X-Forwarded-Encrypted: i=1; AL+hErF6vN99vJ3Fmddaa0I1OCV/G8SnYiOCPziLFq0HUkMTFBnjiKL+544ObmnTPVqr5xNcGMCCALsoGadGIg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF6MUx7De0TnP2XmapKRpYmlTA2myUeeYXcoVdeobFkOp8ksAIl
	9LSc+gYW15IgL10OfGb58Y1l1SpCtQ/O/MZiD7npzqtTw7BRRSgkbajK
X-Gm-Gg: AZFdTZeGFFjTMqi5B3eI7jbwK1kKBwjsFzeXhkxqYQTzAn1laaU6drnYdQV9sKM1f8R
	cMHqEJSeMm3qwon0eVLdygzrz29k2ClrmBOzx18GZLiZSENFJlTZ5JmYU6CF2f/qT6glaGgawZP
	WVLzLi/FaXT1y4R2S/xkVDn3rpZvl/Hxp+bdaTBHzs/o+oFkmEx3Bdw4k3Wc5oK5J6syb5qMARz
	jfhiLl3wAwiBvx8XY1q+qQOnIDYhn/VY5nHXgpW3pzFYCKrPMf21BT9waZmhWOPgUY7jCPB0Hud
	E7irnmn7tOxKCZyG/dgkqfNb5z6/MCGd/BjF9x46l692LsMFUGCQSUW8/OLQAL+KRzCdAWgccQO
	7y66AhJSlN1KPg6ulzQhD265LgozNBt3POQAQJpgkKOnQV3e8P16xHzVzHp4SJSV+miuJRRt6XM
	JLGogl7wojJXVlBaPbIe3uVfKsKseWes59Ddf0oYpF5qKVQvjd3TEtK9lcv+wlQM+aS/pxnGcng
	zamFbNvJfNMifs3Ae2MJMZA5j2boloabWLOnJpUqHFQ/3ftYXa0JiNSVHxosHKCsLfIuXUZ4T2K
	4Hwo9a1CzJsCQCtjMtC7L04J4LXQZaPKymjqn41f6oizX5M2E/x+erEXEhobZuSTQYA/oXDk+UH
	iQOp8gyH3n3QnyuorhLI0rWNySBnCji1zj4+Z3l8wcEwQPSssVX+8CswrQq12WZs=
X-Received: by 2002:a17:90b:4acb:b0:3b0:934c:5e41 with SMTP id 98e67ed59e1d1-3b86f311d49mr3743878a91.29.1796840289778;
        Wed, 09 Dec 2026 10:18:09 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b87314b0adsm1896857a91.2.2026.12.09.10.18.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:18:09 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Thu, 10 Dec 2026 04:54:09 +1100
Subject: [PATCH] hwmon: (coretemp) Add Panther Lake and Wildcat Lake to the
 docs
Message-ID: <e7026f4928d9f969d2d127bf08adf51f9cad971b.1796839950.git.jm5905938@gmail.com>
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
Content-Transfer-Encoding: 7bit
To: Guenter Roeck <linux@roeck-us.net>
Cc: Jonathan Corbet <corbet@lwn.net>,
    Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-hwmon@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org

Add Panther Lake and Wildcat Lake to the existing CPUID examples in the
coretemp documentation.

Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
 Documentation/hwmon/coretemp.rst | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/hwmon/coretemp.rst b/Documentation/hwmon/coretemp.rst
index 0cd3438c00ee..ac7d37ac7828 100644
--- a/Documentation/hwmon/coretemp.rst
+++ b/Documentation/hwmon/coretemp.rst
@@ -16,7 +16,8 @@ Supported chips:
 			    - 0x4a (Merrifield Atom), 0x4c (Cherry Trail Atom),
 			    - 0x5a (Moorefield Atom), 0x5c (Apollo Lake Atom),
 			    - 0x7a (Gemini Lake Atom),
-			    - 0x96 (Elkhart Lake Atom), 0x9c (Jasper Lake Atom)
+			    - 0x96 (Elkhart Lake Atom), 0x9c (Jasper Lake Atom),
+			    - 0xcc (Panther Lake), 0xd5 (Wildcat Lake)
 
     Datasheet:
 

base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
-- 
2.56.1

