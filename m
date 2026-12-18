Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606325;
	b=tZE7rvuxmjAkhj9hTeNJScFLhBp4CZP9HJyjnhSlmtHYJSpP/jI3ylVIpjLpacrYCCit
	 Qf/WV9aR/yRLEHxwky2TQwmS2McDucRFEp0/u7JV5glRUOAsvvtZlepm1a2RoPR2JIjC7
	 qV2Ovt1JxqvvV6SHg6WQ9Suc4x6JlgCMXXnWHzvCll51ABPIy3g9tuSCxIHqqfHY+oGlu
	 o1jbCnx5iMIBwod28nlV7UTNmUKrRUlXIzUDrj0hJO1NNzC/xYps0eMn21CoeDgLuK68c
	 2f9oqx7IClPiLdAWsGZUAC7lbAW9e8PQf8AcrRtgCNZ1VZHGSbRFUwAJc8sO3T8azvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606325;
	h=DMARC-Filter:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=cOTIRtwbQU01vMP8qdz03c16URSZ3O3WJX55UY4Ai0o=;
	b=gT0MIUd6lMJ3E2SvQU+eYjLK0XReHzuYPR+qy5RcwPlbgQbPaJ2uh/Zm0bjE4koi66JR
	 wmpZ/Q9z6XEu4C7NF6xgGzrWRrH8vefEKE7Ocs9ZyH0WNvKuXwxXSK2Z6fEYBl6sSrz6C
	 k3Gx/M0hflUHGRSwtdN3Rxwds6RvEkoXJoY5S7bG5+RuxyaevaIkvp/ZyM87YOSYctKNx
	 P8JN2/ug6HK4w5lJSSwF0zZtMb6Vjlrsyr7/tyWqWToFQvIQnTMo/fglL+WxWV9u9/fp+
	 Mj9ltNPW6DKD+uMYN8kLu3D4LmHxBoKqNbQ8MfunoRzR51QFVLac6hGAieYj3fhaHgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=x300JtZy;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A44606A32F;
	Fri, 18 Dec 2026 15:05:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53A44606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=x300JtZy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=Cc:To:Subject:From:Reply-To:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=cOTIRtwbQU01vMP8qdz03c16URSZ3O3WJX55UY4Ai0o=; t=1797606325; x=1798815925; 
	b=x300JtZyls3Dv+Z1u3D4oSF/d/1mJFBCmDdKZs0AuVZQ+cJQZfeenYsmDpUW15XA85D1I+ctSvb
	vLaGLaWQV74gZtraNzXLZiWIQ3oi40FwKlCxP6wbfwziWrSE7jejhzfa2HiJ2ymcFVH0amft72OoJ
	BPHNtHvvCnsOCVJQ8UTasWS51tjRFw7oY+V+Fson2awAgmUfaGny8OYr//hy9qeSFvyrBR+KJCXRC
	CBxPD7p1ZD77zDUgRq4TdhnNnTz9KXop7L4/TsIdWFlgSP/rL4pLQ2g9VzxKWpamHuUElgo+Y9NG7
	fg3/91Z5laZi2xLYa8S3fPscAXmAIoYk5kDQ==;
From: Andreas Kemnade <andreas@kemnade.info>
Subject: [PATCH 0/2] hwmon: consumer interface
Date: Fri, 18 Dec 2026 16:04:25 +0100
Message-Id: <20261218-hwmon-readout-v1-0-8d4cdeb2c2d1@kemnade.info>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAHlLJWsC/yXMTQqAIBBA4avErBPSoL+rRAvLsSZIQ7OC6O5ZL
 b/Fexd4dIQemuQChzt5siaCpwkMkzQjMlLRIDJRcMErNh2LNcyhVDZsLEeteF1WSssCYrM61HR
 +v7b77UM/47C9E7jvBxHEEVZxAAAA
X-Change-ID: 20261218-hwmon-readout-3efd1978dfa6
To: Guenter Roeck <linux@roeck-us.net>
Cc: Michiel van Beers <michielvanbeers@gmail.com>, 
 Pablo Mazzini <pmazzini@gmail.com>, hrdl <git@hrdl.eu>, antoine@ayakael.net, 
 linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Andreas Kemnade <andreas@kemnade.info>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1403; i=andreas@kemnade.info;
 h=from:subject:message-id; bh=dOpDpXIBSuSseEc8jiEId5dB9IPZtblYQEEOP9/i33U=;
 b=owEBbQKS/ZANAwAKAYRhRfpAKNzxAcsmYgBrJUt7sT/XG3/i2QqyFL3qNa3UcTfvk1YSzJ1Dk
 t7fs6AkGCSJAjMEAAEKAB0WIQTY6xCZL0TEE1XHfFiEYUX6QCjc8QUCayVLewAKCRCEYUX6QCjc
 8StVD/9dh/3zd8ZkdqtPhGRNJmIKR7HYpcaQq3LH9dhI0T+jspfBw2WIj6l+CNj8+cPSBbHWagY
 3ojlshSWc++TIHFgG2rAce+j/uYFZmSXJSOkmeVI/8CVYRASF2KVqcsHhJ2owzqP8Sfajd0UEOr
 LJEERawblotcGOADttzuvqapq4qIkk8LM3JAQY5dqP2AlpV9IcffboKGbNL0Tmnau77T8ZtC+EU
 2FldaSUmU/XeP1PuGi+CRlOYXjLXJ683+k0aUb8skvUQ/B+A1G5lkeaK2EASMS9+mZn0HMTf4/B
 TVvyoZCAmWkZKsBnUxTWZl04tBNbZof2QcqeLH8861u3DIMc0p/XEzDy0JdV5O2Rdv8BU5Iif9o
 Kh4bMKB5T3MRsJoxLw/TQ0To+dOTUBM/0nh1wnjzOu9Q4mp3vOkQtdjHp7g76BbLcLh5W9el8Tn
 x2WFaAH5Id/HuWg2CNTxjvlsS0RzuDiGGG936Q1/+esLnUcNUtbjvsA9Q1NAP7Ya5WnmSQkPWht
 U+1/QdUX+JG6LY45I+oeiqYBw61SJy5zAFuWD1toiodOLDJ2oXziuAGWS7UbbvYv+JQvaRQZ4kR
 jYBgyO95lUbb2TMhhH5gQm1vXMhGJ0XWk38RSynjwTL74n61Kj2cgvXRbcElb7yg/LcKDiwgIdT
 HXw3jpEDjB8aqVQ==
X-Developer-Key: i=andreas@kemnade.info; a=openpgp;
 fpr=EEC0DB858E66C0DA70620AC07DBD6AC74DE29324

A bunch of patches pops up these days regarding EPD PMICs. These chips
usually also provide temperature information to tune the refresh of
EPDs.
Provide an interface to hwmon now, so everyone can build upon that.
That prevents people from creating iio duplicates or thermal zone wraps
like described in Documentation/devicetree/bindings/display/repaper.txt
To be useful this needs of course #hwmon-sensor-cells added at several
places.
Do not add a common.yaml or something like that now since some sensors
might need #hwmon-sensor-cells = <1> and others <0>.

An example illustrating the usage is added as a second patch not
intended for being merged.

Signed-off-by: Andreas Kemnade <andreas@kemnade.info>
---
Andreas Kemnade (2):
      hwmon: Add consumer interface
      hwmon: (democonsumer) example NOT TO MERGE

 drivers/hwmon/Kconfig        |   6 ++
 drivers/hwmon/Makefile       |   2 +
 drivers/hwmon/democonsumer.c |  91 +++++++++++++++++++++++++++
 drivers/hwmon/hwmon.c        | 144 +++++++++++++++++++++++++++++++++++++++++++
 include/linux/hwmon.h        |  28 +++++++++
 5 files changed, 271 insertions(+)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
change-id: 20261218-hwmon-readout-3efd1978dfa6

Best regards,
--  
Andreas Kemnade <andreas@kemnade.info>

