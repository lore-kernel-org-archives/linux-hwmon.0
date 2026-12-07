Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.33.46.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626112;
	b=tSMecgXfEFNKYbrn62yROpkV6K0/mHeTH3/FB2yXqhv8kZxZ0P+j4gbtTbetJ2fsL2+w
	 lOgxMaGffIxtTigT5ryn7q+rNwKWZXYXe/vcN9bkQb5DyLytoxkjSM2vzbXkZZMJCGm28
	 TzU8wWLnhbh/xSd+OKFLsrY+vbbdbuGOCfAviO0v6Li0QU3NNwGhOoZoSWEyRtTNuHGRl
	 gZaMB+J+3xS0J9kQKlWH7VtyAmbt7CHlxmn263b7gqLS6CGXQJaWOcXAEwVdh1zS2Y7+M
	 7pkXsMUOgpHJxS00pDZPiozPyuZPBLFqRibDZ8afxXyPN485aOuVDRmsjdKU6C2tAtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626112;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=no0njn+cL+f7vXCrGqvRprQiQRabVM+EkjDuKbByygQ=;
	b=lb5qBvIOL4BRgYaGn6yS2jxJjQPByyOVUhb8AZYD6sgwMScmtl6BjIeQ0KG+mHFX7KWp
	 XVDtqs6L7dpo+f2KjpbxAPWrV7fgHVGL/0mN/8wAuVk4Cl/HgoFZGvYsQsHOXxeC6LfDK
	 0pqXfgxqKIyttU53HHD3eF/zjv3KVsdZ+qbqrPk5AOO4DeugsMacnfXDotRu3JY8kQjsh
	 20DbImBwstA0V/9xbKcTCE2lY48hTyZhdWGkCuEpPtbxAo5/IbCZWuBFLttPqciwUgFtg
	 7iVh8jTrgGGx1vVS7Cfiw7/Ygy4NkG+XCfRmkxZGuzkKCa2jmVepodTB0isv6Dzv+MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=3mdeb.com;
	spf=pass smtp.mailfrom=3mdeb.com;
	dkim=pass header.d=3mdeb.com header.i=@3mdeb.com header.a=rsa-sha256 header.s=ovhmo3617313-selector1 header.b=EDyO3ILx;
	arc=none smtp.remote-ip=178.33.46.10
Received: from 4.mo561.mail-out.ovh.net (4.mo561.mail-out.ovh.net [178.33.46.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0881A606A332
	for <linux-hwmon@vger.kernel.org>; Mon,  7 Dec 2026 06:48:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0881A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=3mdeb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=3mdeb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=3mdeb.com header.i=@3mdeb.com header.a=rsa-sha256 header.s=ovhmo3617313-selector1 header.b=EDyO3ILx
Received: from director6.ghost.mail-out.ovh.net (unknown [10.110.43.253])
	by mo561.mail-out.ovh.net (Postfix) with ESMTP id 4jjXjz2mzSz5x7V
	for <linux-hwmon@vger.kernel.org>; Mon,  7 Dec 2026 06:48:23 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-rw7nm (unknown [10.108.54.173])
	by director6.ghost.mail-out.ovh.net (Postfix) with ESMTPS id CB1038039A;
	Mon,  7 Dec 2026 06:48:22 +0000 (UTC)
Received: from 3mdeb.com ([37.59.142.108])
	by ghost-submission-7ccd8bbbb6-rw7nm with ESMTPSA
	id 2B+HIrVWFmtJricAbOUhlQ:T2
	(envelope-from <filip.golas@3mdeb.com>); Mon, 07 Dec 2026 06:48:22 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-108S0020c3669a4-2cb0-4c91-a88f-daf0e5b9b14b,
                    36C03C0CAD89D9D46E7068658BDE17DFAC728EAD) smtp.auth=filip.golas@3mdeb.com
X-OVh-ClientIp:213.192.77.249
From: =?UTF-8?q?Filip=20Go=C5=82a=C5=9B?= <filip.golas@3mdeb.com>
To: =?UTF-8?q?Micha=C5=82=20Kope=C4=87?= <michal.kopec@3mdeb.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Guenter Roeck <linux@roeck-us.net>,
	=?UTF-8?q?Filip=20Go=C5=82a=C5=9B?= <filip.golas@3mdeb.com>
Subject: [PATCH v5 1/3] platform/x86: dasharo-acpi: Extract dasharo_call() from dasharo_read_channel()
Date: Mon,  7 Dec 2026 07:48:17 +0100
Message-ID: <20261207064819.1981211-2-filip.golas@3mdeb.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207064819.1981211-1-filip.golas@3mdeb.com>
References: <20261207064819.1981211-1-filip.golas@3mdeb.com>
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
x-ovh-tracer-id: 6248463010261823471
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTExdDZPsEU/fMNPWGW3sShUaxEU/HOoR4PV1D47KQdOnNW1UTIYXnoH3jL9/NsYOp9WsUPh+vZa5NG5akhk+OS34r3g0WThp2goeiNUC2c3HjDufn8gsSkHxGSVOVUl2oBf5MIqs9Kd8qAtbd5RVQntB78wefux8Za6vpnMXcnjRhqP7yrHBDlZd41wqxh6eJUZQpNB387DB1IRmZe1jBH4IBaflolTMQPtVC83vhyiP0qN339QncBeeWJoAqjpgkm0oznZbb2evJsSjhMyzAezE4AHSg6iCj450SptVcQxG/PCBcr9v12j9CAcSRBIza7Nvr5mY3u1hkvhQcKuFYT9aTJ7XHiyyRix6CQuy/SyZM5BD7XokSfc8b4RomSerwz6PVt50oBAJ+2MnmnnnlBksnyAzWx/j5PPlqCbZWnS47AKyglMO2t4m1wnvClS/vL/1uMK9thtSRGssyA6aT6XEzlK4uNJu3oKLR8OVpM56q4o8cnO8XzZ769OoyO565bXmklquaPKriLKirr1QhI0yWW2YliLeB0QNrInU8ACLHXPRiicYT1QiAVkHwHcFkZWGsTPBP1mNp4zG3exLew3A0tyaKPw5nLC5HqQyhL3IOHxFAFRR6CtI9HaLewCShSIRUmwbZwN7K/c4BnFEt6lAC6UXDhG8tEhAzTgFls0kA
DKIM-Signature: a=rsa-sha256; bh=no0njn+cL+f7vXCrGqvRprQiQRabVM+EkjDuKbByygQ=;
 c=relaxed/relaxed; d=3mdeb.com; h=From; s=ovhmo3617313-selector1;
 t=1796626103; v=1;
 b=EDyO3ILxsYQFLeu1/8JTU0i94P8DzlYnUAyUcOay5II9OJnHlT0+k7tGa79npRDWCP1UfaCR
 I2XmbQeyhwO0JW+5AjUIikhRXN2Uwy8VrakLq56VTRPnIH0wZyA77C0vUPtnPwpVFrLfHOGHZdR
 64LzdEQzBYtOgMTJca5rv73Qa7MuqbkzUWeSyGGnKDR702Bm2zIiR5BFP5EW8pKw3bvwfT0Vcx6
 S3wFW0XX2d8XeNKsCv0a1urVOhRB8s8T3j/z02sOHsYmTsefkI0snnBZaRAOqo5Mbd0mu1YeDcR
 ixJM8JNilnYGceqsbIZ68J0g2qs4F+CKlAQeMhrjpQGiQ==

Move the ACPI method evaluation out of dasharo_read_channel() into a new
dasharo_call() helper, which additionally accepts up to two extra integer
arguments after the channel's group and index. This allows the upcoming
write and fan curve support to reuse the same code path.

No functional change intended.

Signed-off-by: Filip Gołaś <filip.golas@3mdeb.com>
---
 drivers/platform/x86/dasharo-acpi.c | 40 +++++++++++++++++++++--------
 1 file changed, 30 insertions(+), 10 deletions(-)

diff --git a/drivers/platform/x86/dasharo-acpi.c b/drivers/platform/x86/dasharo-acpi.c
index dfea00cdde18..13d97eb43511 100644
--- a/drivers/platform/x86/dasharo-acpi.c
+++ b/drivers/platform/x86/dasharo-acpi.c
@@ -93,13 +93,18 @@ static int dasharo_get_feature_cap_count(struct dasharo_data *data, enum dasharo
 	return count;
 }
 
-static int dasharo_read_channel(struct dasharo_data *data, char *method, enum dasharo_feature feat, int channel, long *value)
+/*
+ * Evaluate a DASH method taking the group and index of a channel, followed by
+ * up to two more integer arguments, and returning an integer.
+ */
+static int dasharo_call(struct dasharo_data *data, const char *method, enum dasharo_feature feat,
+			int channel, const u64 *args, unsigned int n_args, u64 *ret)
 {
 	struct acpi_object_list obj_list;
-	union acpi_object obj[2];
+	union acpi_object obj[4];
 	acpi_handle handle;
 	acpi_status status;
-	u64 val;
+	unsigned int i;
 
 	if (feat >= ARRAY_SIZE(data->capabilities))
 		return -EINVAL;
@@ -107,20 +112,35 @@ static int dasharo_read_channel(struct dasharo_data *data, char *method, enum da
 	if (channel >= data->caps_found[feat])
 		return -EINVAL;
 
+	if (n_args > ARRAY_SIZE(obj) - 2) // 2 fixed args always at obj[0] and obj[1]
+		return -EINVAL;
+
 	obj[0].type = ACPI_TYPE_INTEGER;
 	obj[0].integer.value = data->capabilities[feat][channel].group;
 	obj[1].type = ACPI_TYPE_INTEGER;
 	obj[1].integer.value = data->capabilities[feat][channel].index;
-	obj_list.count = 2;
-	obj_list.pointer = &obj[0];
+	for (i = 0; i < n_args; ++i) {
+		obj[2 + i].type = ACPI_TYPE_INTEGER;
+		obj[2 + i].integer.value = args[i];
+	}
+	obj_list.count = 2 + n_args;
+	obj_list.pointer = obj;
 
 	handle = ACPI_HANDLE(&data->pdev->dev);
-	status = acpi_evaluate_integer(handle, method, &obj_list, &val);
-	if (ACPI_FAILURE(status))
-		return -ENODEV;
+	status = acpi_evaluate_integer(handle, (acpi_string)method, &obj_list, ret);
+	return ACPI_FAILURE(status) ? -ENODEV : 0;
+}
 
-	*value = val;
-	return 0;
+static int dasharo_read_channel(struct dasharo_data *data, const char *method,
+				enum dasharo_feature feat, int channel, long *value)
+{
+	u64 val;
+	int ret;
+
+	ret = dasharo_call(data, method, feat, channel, NULL, 0, &val);
+	if (!ret)
+		*value = val;
+	return ret;
 }
 
 static int dasharo_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
-- 
2.56.1

