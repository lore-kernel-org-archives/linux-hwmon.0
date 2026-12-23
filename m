Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034589;
	b=RjcDmKn4hOlS0w96bzEtaJYawhfQd5ltWoFJF9vQwvGLOU5cuQgj5ZbFUEn8t1vyhe89
	 oN9mAMu8aC9JAKo4DGbXBU+LDakfQBvPbZK/fdC1hb7kqaBg/+gpojVlWa2JGj2sAIcWt
	 hvvA7D2MXUh7hmPYGU9+6BmSgF1EQPZtq53oWt1+L6yqaE/uYZMq5a9c1bU61U4JydRQh
	 vmFQX0a95t8NExK2YswLbFSw+gjoEc953wqZb3KijEymfafgZA4pqQa7dO34EiQG8GtOj
	 kmPocHGWmTIzG4xFM1BDfUmjGTVXdLtsz/OiTDlyLHA+I0XCl8zTtrUXJhTJYMvQE5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034589;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=owFBwWfMyL0NgecLdW1NFahCObptTA2N5AFNRxNOfpg=;
	b=xpH/cfhjWyRagJSpX8aUKgqFlZlytJLlrdYk1uaLVT6d78aiKpYxBN+eiin9YXAleWJz
	 1r2ylclvbluLFdOBk5alyNVPRP4hkbIpWFRhucRGkN1MDenDiVgZm1BIKwd713/gg1VIM
	 5fTtZf7YxAhcnV0OxeRDW9H8GSvHqzhh8UYsamfFF7B0pSo7Y0BEEGpdsWmyvZX5Su9jW
	 xDV2RCxNh5tHDmQbDOEfuZYQf7rUvVbbkI424P7OLxlyPnBNIlERDoYiTNiHe7x17YFlf
	 3oWGxOOHPSZVQOFV5j/3NPsHrI22buCSPlXZQjXYiScX1Q1JXQYRKp+TotomtAOptxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V1vsmafR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2873606A31A
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 14:03:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V1vsmafR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B602B1F000D9;
	Wed, 23 Dec 2026 14:03:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798034588;
	bh=owFBwWfMyL0NgecLdW1NFahCObptTA2N5AFNRxNOfpg=;
	h=From:To:Subject:Date;
	b=V1vsmafR9G24CHlxY85jymJIqvJ5+ZMuLhh94pESoZtsm0kymMqQhA/1r2BxQd7dE
	 P9jY3YEB9DWRiPNkT8eySMbU3++djd5XaQsZ5scxrnW/EEHeEL5vXrEoCctvl+G9Py
	 r5xm6Rn1nrzBOaAc0uV7ngwWH5irU6HNtrjXBCJ6bmx6EO1RDYlV+6o7Kfkv/PkjmT
	 dfHv3Hi6/8+AEwNdJC3ZE8NE4hVmFOiTvXIuJeiaGM05s4iCbZMqkpA/egucldpbxG
	 bLzuGZ+DrRVKgyuWTQLYn/9jRN7lQFjT2CuLXC/WbpUntLPzfdXKjsCicq94qaUym7
	 jsO16XSmy9lwQ==
From: Imre Kaloz <kaloz@kernel.org>
To: Guenter Roeck <linux@roeck-us.net>,
	linux-hwmon@vger.kernel.org
Subject: [PATCH] hwmon: (adt7470) Use hwmon_temp_input in adt7470_is_visible()
Date: Wed, 23 Dec 2026 15:03:05 +0100
Message-ID: <20261223140305.28126-1-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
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

The inner switch on attr in adt7470_is_visible() tests hwmon_temp, the
sensor type, instead of hwmon_temp_input, the attribute. The two enums
happen to share the value 1, so temp*_input is made visible as intended.

No functional change.

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/hwmon/adt7470.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hwmon/adt7470.c b/drivers/hwmon/adt7470.c
index aeec1b8bc026..0fcb3c2bb5d6 100644
--- a/drivers/hwmon/adt7470.c
+++ b/drivers/hwmon/adt7470.c
@@ -1348,7 +1348,7 @@ static umode_t adt7470_is_visible(const void *_data, enum hwmon_sensor_types typ
 	switch (type) {
 	case hwmon_temp:
 		switch (attr) {
-		case hwmon_temp:
+		case hwmon_temp_input:
 		case hwmon_temp_alarm:
 			mode = 0444;
 			break;

base-commit: 5fa67fc46bb2db7e9279449e4b0ca4e375511629
-- 
2.47.3

