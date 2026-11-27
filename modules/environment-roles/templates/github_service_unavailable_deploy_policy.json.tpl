{
    "Statement": [
        {
            "Action": [
                "elasticloadbalancing:DescribeLoadBalancers",
                "elasticloadbalancing:DescribeListeners",
                "elasticloadbalancing:DescribeTargetGroups",
                "elasticloadbalancing:DescribeTags",
                "elasticloadbalancing:ModifyListener",
                "elasticloadbalancing:DescribeRules",
                "elasticloadbalancing:ModifyRule"
            ],
            "Effect": "Allow",
            "Resource": "*",
            "Sid": "ServiceUnavailableDeploy"
        },
        {
          "Effect": "Allow",
          "Action": [
            "ecs:ListClusters",
            "ecs:ListServices",
            "ecs:DescribeClusters",
            "ecs:DescribeServices"
          ],
          "Resource": [
            "arn:aws:ecs:eu-west-2:${account_id}:service/transferservice_${environment}/transferservice_service_${environment}",
            "arn:aws:ecs:eu-west-2:${account_id}:service/frontend_${environment}/frontend_service_${environment}",
            "arn:aws:ecs:eu-west-2:${account_id}:service/keycloak_${environment}/keycloak_service_${environment}",
            "arn:aws:ecs:eu-west-2:${account_id}:service/consignmentapi_${environment}/consignmentapi_service_${environment}"
          ]
        },
        {
          "Effect": "Allow",
          "Action": "ecs:UpdateService",
          "Resource": [
            "arn:aws:ecs:${account_id}:service/transferservice_${environment}/*",
            "arn:aws:ecs:${account_id}:service/frontend_${environment}/*",
            "arn:aws:ecs:${account_id}:service/keycloak_${environment}/*",
            "arn:aws:ecs:${account_id}:service/consignmentapi_${environment}/*"
          ]
        }
    ],
    "Version": "2012-10-17"
}
